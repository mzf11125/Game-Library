// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Game Library Contract
/// A shared object for managing gamelibrary.
/// Rules:
/// - anyone can create and share a gamelibrary
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module gamelibrary::contract {
  /// A shared gamelibrary object.
  public struct Gamelibrary has key {
    id: UID,
    owner: address,
    game_count: u64
  }

  /// Create and share a Gamelibrary object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Gamelibrary {
      id: object::new(ctx),
      owner: ctx.sender(),
      game_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_game(manager: &mut Gamelibrary, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.game_count = manager.game_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_game(manager: &mut Gamelibrary, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.game_count > 0, 1);
    manager.game_count = manager.game_count - 1;
  }

  /// Get count
  public fun get_game_count(manager: &Gamelibrary): u64 {
    manager.game_count
  }
}
