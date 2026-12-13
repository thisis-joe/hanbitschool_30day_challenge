-- Preserve existing classroom IDs, join codes, start dates and student records.
insert into classrooms (id, school_id, grade_label, class_number, join_code, start_date)
select gen_random_uuid(), '00000000-0000-4000-8000-000000000001', grade, 1,
       -- Each random byte selects one of the 32 symbols used by JoinCodeGenerator.
       string_agg(substr('ABCDEFGHJKLMNPQRSTUVWXYZ23456789',
                         1 + get_byte(uuid_send(gen_random_uuid()), 0) % 32, 1), ''),
       (current_timestamp at time zone 'Asia/Seoul')::date
from (values ('1'), ('2'), ('3')) as grades(grade)
cross join generate_series(1, 8)
group by grade
on conflict on constraint uq_classroom_tuple do nothing;
