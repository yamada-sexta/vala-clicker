using Clicker;

void test_requirement_is_met () {
    // Setup
    var upgrade = new Upgrade ("Test Upgrade", "Test Description", 100.0, 1.5, UpgradeType.AUTO_CLICK, 1.0);
    var requirement = new Requirement (upgrade, 5);

    // Test case 1: level < required_level
    upgrade.level = 4;
    assert (!requirement.is_met ());

    // Test case 2: level == required_level
    upgrade.level = 5;
    assert (requirement.is_met ());

    // Test case 3: level > required_level
    upgrade.level = 6;
    assert (requirement.is_met ());
}

void test_add_clicks_basic () {
    var progression = new Progression ();
    progression.execute_debug_command ("reset");

    // Manual click
    progression.add_clicks (10.0, true);
    assert (progression.count == 10.0);
    assert (progression.total_clicks_ever == 10.0);

    // Automatic click
    progression.add_clicks (5.0, false);
    assert (progression.count == 15.0);
    assert (progression.total_clicks_ever == 15.0);
}

void test_add_clicks_xp () {
    var progression = new Progression ();
    progression.execute_debug_command ("reset");

    // Manual click: 20% XP
    progression.add_clicks (100.0, true);
    assert (progression.xp == 20.0);

    // Automatic click: 5% XP
    progression.add_clicks (100.0, false);
    assert (progression.xp == 25.0);
}

void test_add_clicks_multiplier () {
    var progression = new Progression ();
    progression.execute_debug_command ("reset");

    // Set level to 11 (multiplier should be 1.0 + 10 * 0.02 = 1.2)
    progression.execute_debug_command ("set_level 11");
    assert (progression.global_multiplier == 1.2);

    // 100 base clicks * 1.2 multiplier = 120 clicks
    progression.add_clicks (100.0, true);
    assert (progression.count == 120.0);
    // 120 clicks * 20% XP = 24 XP
    assert (progression.xp == 24.0);
}

void test_add_clicks_level_up () {
    var progression = new Progression ();
    progression.execute_debug_command ("reset");

    // Level 1: BASE_XP = 50.0. Manual click XP ratio = 0.2.
    // Need 250 manual clicks (no multiplier) to reach 50 XP.
    progression.add_clicks (250.0, true);

    assert (progression.level == 2);
    assert (progression.xp == 0.0);
    // XP for level 2: 50 * 1.3^(2-1) = 65.0
    assert (progression.xp_to_next_level == 65.0);
    // Multiplier for level 2: 1.0 + (2-1)*0.02 = 1.02
    assert (progression.global_multiplier == 1.02);
}

void test_add_clicks_signals () {
    var progression = new Progression ();
    progression.execute_debug_command ("reset");

    int updated_called = 0;
    int leveled_up_called = 0;

    progression.updated.connect (() => {
        updated_called++;
    });

    progression.leveled_up.connect ((old_level, new_level) => {
        assert (old_level == 1);
        assert (new_level == 2);
        leveled_up_called++;
    });

    // Trigger updated signal
    progression.add_clicks (10.0, true);
    assert (updated_called == 1);
    assert (leveled_up_called == 0);

    // Trigger level up (240 more clicks to reach 50 XP)
    progression.add_clicks (240.0, true);
    assert (updated_called == 2);
    assert (leveled_up_called == 1);
}

int main (string[] args) {
    Test.init (ref args);

    Test.add_func ("/clicker/progression/requirement_is_met", test_requirement_is_met);
    Test.add_func ("/clicker/progression/add_clicks_basic", test_add_clicks_basic);
    Test.add_func ("/clicker/progression/add_clicks_xp", test_add_clicks_xp);
    Test.add_func ("/clicker/progression/add_clicks_multiplier", test_add_clicks_multiplier);
    Test.add_func ("/clicker/progression/add_clicks_level_up", test_add_clicks_level_up);
    Test.add_func ("/clicker/progression/add_clicks_signals", test_add_clicks_signals);

    return Test.run ();
}
