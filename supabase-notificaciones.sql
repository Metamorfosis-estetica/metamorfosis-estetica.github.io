-- Notificaciones al celular cuando alguien reserva (vía ntfy.sh)
-- Ejecutar una sola vez en Supabase > SQL Editor
create extension if not exists pg_net;

create or replace function avisar_reserva() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  begin
    perform net.http_post(
      url := 'https://ntfy.sh',
      body := jsonb_build_object(
        'topic', 'metamorfosis-79c48678af61',
        'title', 'Nueva reserva',
        'message', coalesce(new.data->>'name','Una clienta') || ' reservó ' || coalesce(new.data->>'svc','un servicio')
                   || ' el ' || new.day || ' a las ' || new.time,
        'priority', 4,
        'tags', jsonb_build_array('calendar')
      )
    );
  exception when others then
    null; -- si el aviso falla, la reserva igual se guarda
  end;
  return new;
end $$;

drop trigger if exists t_avisar on bookings;
create trigger t_avisar after insert on bookings
  for each row when ((new.data->>'st') = 'p')
  execute function avisar_reserva();
