package com.auth.demo;

import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class DatabaseUserDetailsService implements UserDetailsService {
  private final UserRepository userRepository;

  @Override
  public @NonNull User loadUserByUsername(@NonNull String username) {
    return userRepository.findByUsername(username).orElseThrow(() -> new UsernameNotFoundException("User not found"));
  }
}
