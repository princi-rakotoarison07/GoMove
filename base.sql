CREATE TABLE hotel (
    id_hotel SERIAL PRIMARY KEY,
    nom_hotel VARCHAR(150) NOT NULL
);

CREATE TABLE reservation (
    id_reservation SERIAL PRIMARY KEY,
    id_client VARCHAR(50) NOT NULL,       
    nbr_passager INTEGER NOT NULL CHECK (nbr_passager > 0),
    id_hotel INTEGER NOT NULL,
    date_resa DATE NOT NULL,

    CONSTRAINT fk_reservation_hotel
        FOREIGN KEY (id_hotel)
        REFERENCES hotel(id_hotel)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
CREATE INDEX idx_reservation_date ON reservation(date_resa);
CREATE INDEX idx_reservation_client ON reservation(id_client);
