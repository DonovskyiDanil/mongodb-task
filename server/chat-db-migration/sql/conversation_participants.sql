CREATE TABLE conversation_participants (
    conversationId INT NOT NULL,
    userId INT NOT NULL,

    PRIMARY KEY (conversationId, userId),

    CONSTRAINT fk_conversation
        FOREIGN KEY (conversationId)
        REFERENCES conversations(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_user
        FOREIGN KEY (userId)
        REFERENCES users(id)
        ON DELETE CASCADE
);
