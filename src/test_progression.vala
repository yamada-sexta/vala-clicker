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

int main (string[] args) {
    Test.init (ref args);

    Test.add_func ("/clicker/progression/requirement_is_met", test_requirement_is_met);

    return Test.run ();
}
