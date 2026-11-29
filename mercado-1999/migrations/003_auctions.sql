-- status: scheduled(경매 시작 전), active(경매 중), ended(경매 종료),
--         sold(낙찰), unsold(유찰), cancelled(판매 취소)
CREATE TABLE IF NOT EXISTS auctions (
    id                  BIGINT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
    item_id             BIGINT          NOT NULL,
    highest_bidder_id   BIGINT          NULL,
    status              VARCHAR(20)     NOT NULL DEFAULT 'scheduled',
    bid_increment       DECIMAL(15, 2)  NOT NULL,
    start_price         DECIMAL(15, 2)  NOT NULL,
    highest_price       DECIMAL(15, 2)  NULL,
    buy_now_price       DECIMAL(15, 2)  NULL,
    start_at            DATETIME        NOT NULL,
    end_at              DATETIME        NOT NULL,
    created_at          DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at          DATETIME        NULL DEFAULT NULL,
    CONSTRAINT
        fk_auctions_item_id FOREIGN KEY (item_id) REFERENCES items(id),
    CONSTRAINT
        fk_auctions_highest_bidder_id FOREIGN KEY (highest_bidder_id) REFERENCES users(id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;
