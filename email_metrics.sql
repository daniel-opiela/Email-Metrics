WITH union_data AS (
    SELECT
        DATE_ADD(ss.date, INTERVAL s.sent_date DAY) AS date,
        sp.country,
        COUNT(DISTINCT s.id_message) AS sent_cnt,
        COUNT(DISTINCT o.id_message) AS open_cnt,
        COUNT(DISTINCT v.id_message) AS click_cnt,
        NULL AS account_cnt
    FROM `DA.email_sent` s
    LEFT JOIN `DA.account_session` ac
        ON s.id_account = ac.account_id
    LEFT JOIN `DA.session_params` sp
        ON ac.ga_session_id = sp.ga_session_id
    LEFT JOIN `DA.email_open` o
        ON s.id_message = o.id_message
    LEFT JOIN `DA.email_visit` v
        ON o.id_message = v.id_message
    JOIN `DA.session` ss
        ON ac.ga_session_id = ss.ga_session_id
    GROUP BY sp.country, DATE_ADD(ss.date, INTERVAL s.sent_date DAY)

    UNION ALL

    SELECT
        ss.date,
        sp.country,
        NULL, NULL, NULL,
        COUNT(ac.account_id) AS account_cnt
    FROM `DA.account_session` ac
    LEFT JOIN `DA.session_params` sp
        ON ac.ga_session_id = sp.ga_session_id
    JOIN `DA.session` ss
        ON ac.ga_session_id = ss.ga_session_id
    GROUP BY ss.date, sp.country
)

SELECT
    date,
    country,
    SUM(sent_cnt) AS sent_cnt,
    SUM(open_cnt) AS open_cnt,
    SUM(click_cnt) AS click_cnt,
    SUM(account_cnt) AS account_cnt
FROM union_data
GROUP BY date, country
