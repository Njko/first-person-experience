// Overpowered Pistol for Doom
// This replaces the standard pistol with an insanely powerful version

class OPPistol : Pistol replaces Pistol
{
    Default
    {
        Weapon.SelectionOrder 1900;
        Weapon.AmmoUse 0;  // No ammo consumption - infinite ammo!
        Weapon.AmmoGive 50;
        Weapon.AmmoType "Clip";
        Obituary "%o was obliterated by %k's overpowered pistol.";
        +WEAPON.WIMPY_WEAPON
        +WEAPON.NOAUTOFIRE  // We'll handle auto-fire manually
        Inventory.Pickupmessage "You got the OVERPOWERED pistol!";
        Tag "Overpowered Pistol";
    }

    States
    {
        Ready:
            PISG A 1 A_WeaponReady;
            Loop;

        Deselect:
            PISG A 1 A_Lower;
            Loop;

        Select:
            PISG A 1 A_Raise;
            Loop;

        Fire:
            PISG A 2
            {
                // Fire multiple super-powered shots at once
                A_FireBullets(0.5, 0.5, 5, 100, "BulletPuff");  // 5 bullets, 100 damage each!
                A_StartSound("weapons/pistol", CHAN_WEAPON);
                A_GunFlash();

                // Add explosive damage at impact point
                A_FireProjectile("OPPistolExplosion", 0, 0, 0, 0);
            }
            PISG B 1;
            PISG C 1;
            PISG B 2 A_ReFire;  // Auto-fire if holding trigger
            Goto Ready;

        Flash:
            PISF A 2 Bright;
            Goto LightDone;

        Spawn:
            PIST A -1;
            Stop;
    }
}

// Invisible explosive projectile for extra damage
class OPPistolExplosion : Actor
{
    Default
    {
        Radius 1;
        Height 1;
        Speed 1000;
        Damage 50;
        Projectile;
        +RANDOMIZE
        +NODAMAGETHRUST
        +RIPPER  // Penetrates through enemies
        RenderStyle "None";  // Invisible
        SeeSound "";
        DeathSound "weapons/rocklx";  // Explosion sound
    }

    States
    {
        Spawn:
            TNT1 A 2;
            Stop;

        Death:
            TNT1 A 1
            {
                A_Explode(128, 128, XF_HURTSOURCE);  // Big explosion radius
            }
            Stop;
    }
}
