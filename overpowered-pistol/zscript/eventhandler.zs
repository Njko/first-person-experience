// Event handler to give player the overpowered pistol at start
class OPPistolHandler : EventHandler
{
    override void PlayerEntered(PlayerEvent e)
    {
        let player = players[e.PlayerNumber].mo;
        if (player)
        {
            // Give some extra ammo to show off the power
            player.GiveInventory("Clip", 200);
        }
    }
}
