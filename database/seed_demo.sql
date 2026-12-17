-- =============================================================================
-- METRO HCMC - DEMO TRANSACTION & ANALYTICS SEED SCRIPT (IDEMPOTENT)
-- Seeds realistic multi-day revenue, station validations, customers, feedbacks,
-- giftcodes, announcements, and audit logs for demo & README screenshots.
-- =============================================================================
SET search_path = public, api, internal, batch, extensions;

DO $$
DECLARE
  v_admin_id uuid := 'a0000000-0000-0000-0000-000000000001'::uuid;
  v_insp_id  uuid := 'a0000000-0000-0000-0000-000000000002'::uuid;
  v_cust1    uuid := 'a0000000-0000-0000-0000-000000000003'::uuid;
  v_cust2    uuid := 'a0000000-0000-0000-0000-000000000004'::uuid;
  v_cust3    uuid := 'a0000000-0000-0000-0000-000000000005'::uuid;
  v_cust4    uuid := 'a0000000-0000-0000-0000-000000000006'::uuid;
  v_cust5    uuid := 'a0000000-0000-0000-0000-000000000007'::uuid;
  v_cust6    uuid := 'a0000000-0000-0000-0000-000000000008'::uuid;
  v_cust7    uuid := 'a0000000-0000-0000-0000-000000000009'::uuid;
  v_customers uuid[];
  v_stations  text[] := ARRAY['BT','NHTP','BS','VT','TC','TD','AP','RC','PL','BTH','TDU','CNC','DHQG','BXST'];
  v_hot_stations text[] := ARRAY['BT','BT','BT','TD','TD','NHTP','NHTP','BS','AP','TDU','DHQG','BXST','BXST','CNC'];
  v_hash text;
  v_day integer;
  v_ts timestamptz;
  v_tid integer;
  v_uid uuid;
  v_prod text;
  v_price numeric;
  v_from text;
  v_to text;
  v_stops integer;
  v_st text;
  v_i integer;
  v_daily_count integer;
  v_today_base timestamptz := date_trunc('day', NOW()) + INTERVAL '00:05:00';
BEGIN
  -- 1. Additional realistic customers
  v_hash := extensions.crypt('Customer@123456', extensions.gen_salt('bf'));

  INSERT INTO users (user_id, display_name, primary_email, phone_number, address, cccd, birth_date, role, is_active, created_at) VALUES
    (v_cust2, 'Trần Thị Bảo Ngọc', 'baongoc.tran@gmail.com',  '0908123451', 'TP. Thủ Đức, TP.HCM',       '079201004512', '2001-04-15', 'CUSTOMER', TRUE, NOW() - INTERVAL '25 days'),
    (v_cust3, 'Lê Minh Hoàng',     'minhhoang.le@gmail.com',  '0913456782', 'Quận Bình Thạnh, TP.HCM',   '079199008821', '1999-09-20', 'CUSTOMER', TRUE, NOW() - INTERVAL '22 days'),
    (v_cust4, 'Phạm Quốc Khánh',   'quockhanh.pham@gmail.com','0938765433', 'Quận 3, TP.HCM',            '079198003344', '1998-02-11', 'CUSTOMER', TRUE, NOW() - INTERVAL '18 days'),
    (v_cust5, 'Võ Thúy Vy',        'thuyvy.vo@gmail.com',     '0977654324', 'Quận 1, TP.HCM',            '079202006677', '2002-11-05', 'CUSTOMER', TRUE, NOW() - INTERVAL '15 days'),
    (v_cust6, 'Đặng Gia Huy',      'giahuy.dang@gmail.com',   '0909988775', 'Quận Phú Nhuận, TP.HCM',    '079200009911', '2000-07-28', 'CUSTOMER', TRUE, NOW() - INTERVAL '11 days'),
    (v_cust7, 'Huỳnh Ngọc Mai',    'ngocmai.huynh@gmail.com', '0988112236', 'TP. Thủ Đức, TP.HCM',       '079203001122', '2003-01-19', 'CUSTOMER', FALSE, NOW() - INTERVAL '8 days')
  ON CONFLICT (primary_email) DO NOTHING;

  INSERT INTO auth_identities (user_id, provider, email, password_hash, is_primary, provider_user_id) VALUES
    (v_cust2, 'LOCAL', 'baongoc.tran@gmail.com',   v_hash, TRUE, 'baongoc.tran@gmail.com'),
    (v_cust3, 'LOCAL', 'minhhoang.le@gmail.com',   v_hash, TRUE, 'minhhoang.le@gmail.com'),
    (v_cust4, 'LOCAL', 'quockhanh.pham@gmail.com', v_hash, TRUE, 'quockhanh.pham@gmail.com'),
    (v_cust5, 'LOCAL', 'thuyvy.vo@gmail.com',      v_hash, TRUE, 'thuyvy.vo@gmail.com'),
    (v_cust6, 'LOCAL', 'giahuy.dang@gmail.com',    v_hash, TRUE, 'giahuy.dang@gmail.com'),
    (v_cust7, 'LOCAL', 'ngocmai.huynh@gmail.com',  v_hash, TRUE, 'ngocmai.huynh@gmail.com')
  ON CONFLICT (provider, email) DO NOTHING;

  v_customers := ARRAY[v_cust1, v_cust2, v_cust3, v_cust4, v_cust5, v_cust6];

  -- 2. Additional Promotions & Giftcodes
  INSERT INTO promotions (
    code, name, description, promo_type, discount_percent, discount_amount,
    starts_at, ends_at, min_order_amount, max_usage, used_count, ticket_product_code, state, is_active
  ) VALUES
    ('STUDENT50',  'Ưu đãi Sinh viên ĐHQG',       'Giảm 50% cho sinh viên mua vé tuyến Bến Thành - ĐHQG', 'percent', 50, NULL, NOW() - INTERVAL '20 days', NOW() + INTERVAL '180 days', 10000, 500, 42, NULL, TRUE, TRUE),
    ('WEEKEND15',  'Cuối tuần vi vu Metro',        'Giảm 15% cho vé ngày vào Thứ 7 & Chủ Nhật',            'percent', 15, NULL, NOW() - INTERVAL '15 days', NOW() + INTERVAL '90 days',  30000, 300, 27, NULL, TRUE, TRUE),
    ('GIFT3DAY',   'Giftcode Vé 3 Ngày VIP',       'Mã quà tặng trải nghiệm không giới hạn 3 ngày',        'amount',  NULL, 90000, NOW() - INTERVAL '10 days', NOW() + INTERVAL '120 days', 0, 50, 8, 'PASS_3D', TRUE, TRUE),
    ('GIFTMONTH1', 'Giftcode Vé Tháng Tri Ân',     'Tặng 01 vé tháng cho hành khách thân thiết',           'amount',  NULL, 260000, NOW() - INTERVAL '7 days', NOW() + INTERVAL '90 days',  0, 20, 3, 'PASS_MONTH', TRUE, TRUE)
  ON CONFLICT (code) DO NOTHING;

  -- 3. Additional Announcements
  IF (SELECT COUNT(*) FROM announcements) < 3 THEN
    INSERT INTO announcements (title, content_md, visible_from, visible_to, is_active, created_at) VALUES
      (
        'Tăng tần suất chạy tàu giờ cao điểm Tuyến số 1',
        'Từ ngày 15/12, tuyến Metro số 1 tăng tần suất lên **5 phút/chuyến** trong khung giờ 07:00–09:00 và 17:00–19:30.',
        NOW() - INTERVAL '4 days', NOW() + INTERVAL '60 days', TRUE, NOW() - INTERVAL '4 days'
      ),
      (
        'Hỗ trợ thanh toán PayOS & quét QR không chạm',
        'Hành khách có thể thanh toán trực tiếp qua VietQR/PayOS trên ứng dụng và qua cổng soát vé tự động chỉ trong 1 giây.',
        NOW() - INTERVAL '2 days', NOW() + INTERVAL '90 days', TRUE, NOW() - INTERVAL '2 days'
      );
  END IF;

  -- 4. Multi-day tickets, payments & validations (only if demo batch not seeded yet)
  IF (SELECT COUNT(*) FROM tickets) < 10 THEN
    -- Loop over last 13 days + today (day 0)
    FOR v_day IN REVERSE 13..0 LOOP
      v_daily_count := CASE
        WHEN v_day = 0 THEN 12
        WHEN v_day IN (1, 2, 5, 6) THEN 11
        WHEN v_day IN (3, 7, 10) THEN 9
        ELSE 7
      END;

      FOR v_i IN 1..v_daily_count LOOP
        v_uid := v_customers[1 + ((v_day * 7 + v_i) % array_length(v_customers, 1))];
        IF v_day = 0 THEN
          -- Ensure today's records stay strictly on CURRENT_DATE even near midnight
          v_ts := v_today_base - INTERVAL '3 minutes' + (v_i * INTERVAL '15 seconds');
        ELSE
          v_ts := date_trunc('day', NOW()) - (v_day || ' days')::interval + ((7 + (v_i % 12)) || ' hours')::interval + ((v_i * 7 % 55) || ' minutes')::interval;
        END IF;

        -- Mix ticket types realistically
        IF (v_i % 7 = 0) THEN
          v_prod := 'PASS_MONTH';
          v_price := 260000;
          v_from := NULL; v_to := NULL; v_stops := NULL;
        ELSIF (v_i % 5 = 0) THEN
          v_prod := 'PASS_3D';
          v_price := 90000;
          v_from := NULL; v_to := NULL; v_stops := NULL;
        ELSIF (v_i % 3 = 0) THEN
          v_prod := 'PASS_1D';
          v_price := 40000;
          v_from := NULL; v_to := NULL; v_stops := NULL;
        ELSE
          v_prod := 'L1_SINGLE';
          v_from := v_stations[1 + ((v_day + v_i) % 7)];
          v_to   := v_stations[7 + ((v_day * 3 + v_i) % 8)];
          v_stops := internal.fn_calc_stops('L1', v_from, v_to);
          v_price := internal.calc_single_ride_fare_simple('L1', v_stops);
        END IF;

        INSERT INTO tickets (
          user_id, product_code, from_station, to_station, stops, final_price,
          status, valid_from, valid_to, used_at, created_at
        ) VALUES (
          v_uid,
          v_prod,
          v_from,
          v_to,
          v_stops,
          v_price,
          CASE
            WHEN v_prod = 'L1_SINGLE' AND (v_day > 0 OR v_i <= 8) THEN 'USED'::ticket_status
            WHEN v_prod = 'L1_SINGLE' THEN 'NEW'::ticket_status
            WHEN v_prod = 'PASS_1D' AND v_day > 2 THEN 'EXPIRED'::ticket_status
            ELSE 'ACTIVE'::ticket_status
          END,
          CASE WHEN v_prod != 'L1_SINGLE' OR v_day > 0 OR v_i <= 8 THEN v_ts + INTERVAL '1 minute' ELSE NULL END,
          CASE
            WHEN v_prod = 'PASS_1D'    THEN v_ts + INTERVAL '24 hours'
            WHEN v_prod = 'PASS_3D'    THEN v_ts + INTERVAL '72 hours'
            WHEN v_prod = 'PASS_MONTH' THEN v_ts + INTERVAL '720 hours'
            ELSE NULL
          END,
          CASE WHEN v_prod = 'L1_SINGLE' AND (v_day > 0 OR v_i <= 8) THEN v_ts + INTERVAL '2 minutes' ELSE NULL END,
          v_ts
        ) RETURNING ticket_id INTO v_tid;

        -- Paid via PAYOS
        INSERT INTO payments (ticket_id, method, amount, status, transaction_id, created_at, updated_at)
        VALUES (
          v_tid,
          CASE WHEN v_i % 4 = 0 THEN 'DEMO' ELSE 'PAYOS' END,
          v_price,
          'SUCCESS',
          'PAYOS-' || to_char(v_ts, 'YYYYMMDD') || '-' || lpad(v_tid::text, 4, '0'),
          v_ts,
          v_ts
        );

        -- Create validation scans for used/active tickets
        IF v_prod != 'L1_SINGLE' OR v_day > 0 OR v_i <= 8 THEN
          v_st := COALESCE(v_from, v_hot_stations[1 + ((v_day * 5 + v_i) % array_length(v_hot_stations, 1))]);
          INSERT INTO validations (ticket_id, station_code, direction, validated_by, validated_at, note)
          VALUES (
            v_tid,
            v_st,
            'IN',
            v_insp_id,
            v_ts + INTERVAL '2 minutes',
            CASE WHEN v_prod = 'L1_SINGLE' THEN 'Sử dụng vé lượt thành công (IN)' ELSE 'Quét vé pass hợp lệ (IN)' END
          );

          -- Extra checkout scan for half of rides
          IF v_i % 2 = 0 THEN
            INSERT INTO validations (ticket_id, station_code, direction, validated_by, validated_at, note)
            VALUES (
              v_tid,
              COALESCE(v_to, v_hot_stations[1 + ((v_day * 3 + v_i + 3) % array_length(v_hot_stations, 1))]),
              'OUT',
              v_insp_id,
              v_ts + INTERVAL '4 minutes',
              'Xác nhận ra cổng (OUT)'
            );
          END IF;
        END IF;
      END LOOP;
    END LOOP;

    -- 5. Realistic Audit Logs (recent 7 days)
    INSERT INTO audit_log (actor_user, action, object_type, object_id, payload_json, created_at) VALUES
      (v_admin_id, 'ADMIN_UPSERT_PROMOTION',      'PROMOTION',      'STUDENT50',  '{"code":"STUDENT50","discount_percent":50}'::jsonb,                     NOW() - INTERVAL '3 days'),
      (v_admin_id, 'ADMIN_UPSERT_ANNOUNCEMENT',   'ANNOUNCEMENT',   '2',          '{"title":"Tăng tần suất chạy tàu giờ cao điểm"}'::jsonb,                NOW() - INTERVAL '2 days'),
      (v_admin_id, 'ADMIN_UPSERT_TICKET_PRODUCT', 'TICKET_PRODUCT', 'PASS_MONTH', '{"code":"PASS_MONTH","price":260000}'::jsonb,                           NOW() - INTERVAL '1 day'),
      (v_cust2,    'TICKET_CREATED_PASS',         'TICKET',         '10',         '{"product_code":"PASS_MONTH","final_price":260000}'::jsonb,             NOW() - INTERVAL '18 hours'),
      (v_insp_id,  'USE_SINGLE_RIDE',             'ticket',         '12',         '{"station":"BT","direction":"IN","is_auto":false}'::jsonb,              NOW() - INTERVAL '6 hours'),
      (v_insp_id,  'VALIDATE_PASS',               'ticket',         '15',         '{"station":"TD","direction":"IN","is_auto":false}'::jsonb,              NOW() - INTERVAL '2 hours'),
      (v_admin_id, 'ADMIN_SEND_GIFT',             'USER',           v_cust3::text,'{"promo_code":"FREEPASS1"}'::jsonb,                                    NOW() - INTERVAL '30 minutes');
  END IF;

  -- 6. Realistic Passenger Feedbacks
  IF (SELECT COUNT(*) FROM feedbacks) = 0 THEN
    INSERT INTO feedbacks (user_id, title, content, created_at) VALUES
      (v_cust2, 'Trải nghiệm quét mã QR rất nhanh',           'Mình mua vé 1 ngày qua PayOS, ra ga Bến Thành quét mã chưa tới 1 giây đã mở cổng. Rất tiện lợi!',                           NOW() - INTERVAL '5 days'),
      (v_cust3, 'Đề xuất bổ sung gói vé tuần cho dân văn phòng','Tàu sạch đẹp và đúng giờ. Mong hệ thống bổ sung thêm gói vé 7 ngày (PASS_7D) để tiết kiệm hơn cho người đi làm.',        NOW() - INTERVAL '3 days'),
      (v_cust4, 'Bản đồ tìm ga gần nhất rất hữu ích',         'Tính năng định vị ga gần nhất trên app Mobile giúp mình dễ tìm lối vào ga Thảo Điền và An Phú.',                           NOW() - INTERVAL '2 days'),
      (v_cust5, 'Góp ý về biển chỉ dẫn lối ra ga Ba Son',     'Nên thêm chỉ dẫn rõ hơn hướng ra đường Tôn Đức Thắng ở tầng trung chuyển ga Ba Son.',                                      NOW() - INTERVAL '1 day'),
      (v_cust1, 'Thanh toán PayOS ổn định',                   'Đã dùng thử mã giảm giá METRO2026, trừ tiền và cấp vé QR ngay lập tức trong mục Vé của tôi.',                              NOW() - INTERVAL '4 hours');
  END IF;

  -- 7. Sample Personal Notifications for customer@metro.com
  IF (SELECT COUNT(*) FROM notifications WHERE user_id = v_cust1) = 0 THEN
    INSERT INTO notifications (user_id, title, content, type, is_read, created_at) VALUES
      (v_cust1, 'Quà tặng trải nghiệm Metro HCMC', 'Cảm ơn bạn đã đồng hành cùng Tuyến Metro số 1! Nhập mã FREEPASS1 để nhận 01 vé 1 ngày miễn phí.', 'PERSONAL', FALSE, NOW() - INTERVAL '1 day'),
      (v_cust1, 'Thanh toán thành công',           'Vé 30 Ngày (Vé Tháng) của bạn đã được kích hoạt và sẵn sàng sử dụng tại tất cả 14 nhà ga.',      'PERSONAL', TRUE,  NOW() - INTERVAL '6 hours');
  END IF;
END $$;
