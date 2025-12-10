const HelloWorld = artifacts.require("HelloWorld");

contract("HelloWorld", (accounts) => {
  it("sets and reads yourName", async () => {
    const helloWorld = await HelloWorld.deployed();
    await helloWorld.setName("User Name", { from: accounts[0] });
    const result = await helloWorld.yourName();
    assert(result === "User Name", "the name should be updated on contract");
  });
});
