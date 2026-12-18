select*from proteins;
explain select*from proteins where pid like "5TG%";
create index idx1 on proteins(pid);
alter table proteins drop index idx;
create unique index idx2 on proteins(accession);
create unique index idx3 on proteins(accession,pid);
show index from proteins;

