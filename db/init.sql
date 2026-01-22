CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    read BOOLEAN DEFAULT FALSE
);

INSERT INTO books (title, read) VALUES
('Eu sou o número quatro', true),
('O poder dos seis', true),
('A ascensão dos nove', true),
('A queda de cinco', true),
('A vingança de sete', true),
('O destino da número dez', true),
('Unidos somos um', false),
('Hobbit', true),
('Nicolau São Norte e a Batalha Contra o Rei dos Pesadelos', true),
('Coelhoberto Pascoal e os ovos guerreiros no centro da Terra', true),
('Moby Dick', false),
('Dom Quixote', false),
('Aljubarrota', false),
('Górgias', false),
('Apologia de Sócrates', false),
('Críton', false),
('O Banquete', false),
('Fédon', false),
('Parmênides', false),
('Teeteto', false),
('O Sofista', false),
('A morte de Ivan Ilitch', false);
