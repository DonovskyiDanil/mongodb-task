CREATE TABLE messages (
    id SERIAL PRIMARY KEY,
    conversationId INT NOT NULL,
    senderId INT NOT NULL,
    text TEXT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_message_conversation
        FOREIGN KEY (conversationId)
        REFERENCES conversations(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_message_sender
        FOREIGN KEY (senderId)
        REFERENCES users(id)
        ON DELETE CASCADE
);
