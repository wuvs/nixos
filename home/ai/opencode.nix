{inputs, ...}: {
  programs.opencode = {
    enable = true;
    cli = {
      theme = {
        name = "matugen";
      };
    };
    skills = {
      rust-skills = "${inputs.rust-skills}";
      rust-best-practices = "${inputs.apollo-skills}/skills/rust-best-practices";
    };
  };
}
