INSERT INTO oauth2_registered_client (id,
                                      client_id,
                                      client_id_issued_at,
                                      client_secret,
                                      client_secret_expires_at,
                                      client_name,
                                      client_authentication_methods,
                                      authorization_grant_types,
                                      redirect_uris,
                                      post_logout_redirect_uris,
                                      scopes,
                                      client_settings,
                                      token_settings)
VALUES ('1',
        'demo-client',
        CURRENT_TIMESTAMP,
        '$2a$10$HDgRxXANnmm84cF34.uYQ.tmv092UFQk7X.yhVzFJfAtgeoLUele2', --secret--
        NULL,
        'My Frontend App',
        'client_secret_basic',
        'authorization_code,refresh_token',
        'http://127.0.0.1:8080/login/oauth2/code/demo-client',
        NULL,
        'openid,profile',
        '{"@class":"java.util.Collections$UnmodifiableMap","settings.client.require-proof-key":true}',
        '{"@class":"java.util.Collections$UnmodifiableMap"}');


-- Insert the user into the main table
INSERT INTO app_users (username, password, enabled)
VALUES ('admin', '$2a$10$.mDWGSE6S77LCHYnkOuj8.Nb9RXejmiKSbI8LC9WOmrrXU1A0FNOq', TRUE); --123--

-- Insert the Enum value into the collection table
INSERT INTO user_roles (username, role)
VALUES ('admin', 'ROLE_ADMIN');

INSERT INTO user_roles (username, role)
VALUES ('admin', 'ROLE_USER');