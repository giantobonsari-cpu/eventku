-- Eventku database.sql
create table if not exists kategori (id bigint generated always as identity primary key, nama text unique not null);
create table if not exists event (id bigint generated always as identity primary key, nama text not null, kategori text not null, tanggal text not null, jam text not null, lokasi text not null, harga int default 0, kuota int not null, terdaftar int default 0, deskripsi text, emoji text, penyelenggara text);
create table if not exists pendaftaran (id bigint generated always as identity primary key, kode text unique not null, nama_peserta text not null, kelas text not null, event_id bigint references event(id), status text default 'terdaftar', dibuat timestamptz default now());
alter table kategori enable row level security; alter table event enable row level security; alter table pendaftaran enable row level security;
create policy "baca publik" on kategori for select using(true);
create policy "event baca publik" on event for select using(true);
insert into kategori(nama) values ('Lomba'),('Seminar'),('Seni'),('Olahraga'),('Sosial') on conflict do nothing;
insert into event(nama,kategori,tanggal,jam,lokasi,harga,kuota,terdaftar,deskripsi,emoji,penyelenggara) values
('Lomba Cerdas Cermat','Lomba','Sabtu, 14 Des 2026','08:00 - 12:00','Aula Sekolah',0,30,22,'Adu cepat dan tepat antar kelas, hadiah jutaan!','🧠','OSIS'),
('Seminar AI & Masa Depan','Seminar','Senin, 16 Des 2026','09:00 - 11:00','Lab Komputer',0,50,35,'Kenalan sama AI, cara pakai AI buat belajar.','🤖','Coding Club'),
('Pentas Seni Akhir Tahun','Seni','Jumat, 20 Des 2026','15:00 - 20:00','Lapangan Utama',10000,200,150,'Tari, band, drama, dan fashion show.','🎭','OSIS'),
('Turnamen Futsal Antar Kelas','Olahraga','Sabtu, 21 Des 2026','07:30 - 15:00','Lapangan Futsal',15000,32,28,'Rebut piala bergilir + uang pembinaan.','⚽','Ekskul Futsal'),
('Bakti Sosial & Donor Darah','Sosial','Minggu, 22 Des 2026','08:00 - 11:00','Aula Sekolah',0,100,60,'Bagi sembako + donor darah bareng PMI.','❤️','PMR'),
('Workshop Fotografi','Seminar','Sabtu, 28 Des 2026','09:00 - 12:00','Ruang OSIS',0,25,12,'Belajar foto + editing bareng fotografer pro.','📷','Ekskul Fotografi'),
('Lomba E-Sport Mobile Legends','Lomba','Minggu, 29 Des 2026','10:00 - 17:00','Lab Komputer',20000,32,30,'Mabar 5v5, hadiah skin + uang tunai.','🎮','Esport Club'),
('Bazar Makanan Sekolah','Sosial','Senin, 30 Des 2026','09:00 - 13:00','Lapangan Utama',0,40,25,'Jualan makanan karya siswa, seru!','🍔','Koperasi'),
('Pelatihan Public Speaking','Seminar','Selasa, 31 Des 2026','13:00 - 15:00','Perpustakaan',0,30,18,'Berani ngomong di depan umum tanpa grogi.','🎤','OSIS'),
('Lomba Desain Poster','Lomba','Rabu, 1 Jan 2027','08:00 - 11:00','Ruang Seni',5000,20,10,'Desain poster tema lingkungan, karya dipajang.','🎨','Ekskul Seni');
