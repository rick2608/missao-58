CREATE table professor (
  matricula_funcional varchar (6) PRIMARY key,
  nome varchar (60) NOT NULL,
  valor_hora_aula decimal (4,2)
  );
  
  CREATE TABLE disciplina (
    codigo varchar (5)PRIMARY KEY,
    nome varchar (30) NOT NULL,
    carga_horaria_total int
    );
    
    CREATE table professor_ministra_disciplina(
    fk_matricula_funcional varchar (6),
    fk_codigo_disciplina varchar (5),
      
    PRIMARY key (fk_matricula_funcional, fk_codigo_disciplina),
    FOREIGN key (fk_matricula_funcional) REFERENCES professor(matricula_funcional),
    FOREIGN key (fk_codigo_disciplina) REFERENCES disciplina (codigo)
   );
    
   INSERT into professor (matricula_funcional, nome, valor_hora_aula)
   
   values ('012548', 'Ana Maria da Silva', 38.56),
           ('741258', 'Luiz de Souza', 27.33),
           ('587996', 'Leonardo Perim de Almeida', 45.98),
           ('020248', 'Marilza Amorim', 29.18),
           ('018745', 'Bruno Costa', 40,89),
           ('330981', 'Carla Souza', 48.10),
           ('189045', 'Jocimar Amorim', 28.97),
           ('067101', 'Amanda Perim', 38.16),
           ('789903', 'Lourdes de Assis', 31.15);
           
   INSERT into disciplina (codigo, nome,carga_horaria_total)
   
   values ('WEB01', 'Desenvolvimento Web', 160),
           ('WEB02', 'Desenvolvimento Web II', 140),
           ('PJF01', 'Projeto Final I' , 140),
           ('PJF02', 'Projeto Final II' , 120),
           ('PJF03', 'Projeto Final III' , 120);
           
   INSERT into professor_ministra_disciplina (fk_matricula_funcional, fk_codigo_disciplina)
   
   values ('012548', 'WEB01'),
           ('012548', 'WEB02'),
           ('741258', 'WEN01'),
           ('741258', 'PJF01'),
           ('020248', 'PJF02'),
           ('018745', 'WEB02'),
           ('540098', 'PJF03'),
           ('330981', 'PJF01'),
           ('189045', 'WEB01
            ,');
           