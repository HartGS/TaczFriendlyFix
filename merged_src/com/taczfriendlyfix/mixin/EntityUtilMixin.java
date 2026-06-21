package com.taczfriendlyfix.mixin;

import com.tacz.guns.entity.EntityKineticBullet;
import java.util.List;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.projectile.Projectile;
import net.minecraft.world.scores.Team;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

@Mixin(targets = "com/tacz/guns/util/EntityUtil")
public class EntityUtilMixin {
    @Inject(method = "findEntityOnPath", at = @At("RETURN"), cancellable = true)
    private static void onFindEntityOnPath(Projectile bulletEntity, Vec3 startVec, Vec3 endVec, CallbackInfoReturnable<EntityKineticBullet.EntityResult> cir) {
        EntityKineticBullet.EntityResult result = cir.getReturnValue();
        if (result != null) {
            Entity owner = bulletEntity.m_19749_();
            if (owner != null && isSameTeam(owner, result.getEntity())) {
                cir.setReturnValue(null);
            }
        }
    }

    @Inject(method = "findEntitiesOnPath", at = @At("RETURN"), cancellable = true)
    private static void onFindEntitiesOnPath(Projectile bulletEntity, Vec3 startVec, Vec3 endVec, CallbackInfoReturnable<List<EntityKineticBullet.EntityResult>> cir) {
        Entity owner = bulletEntity.m_19749_();
        if (owner == null) return;
        List<EntityKineticBullet.EntityResult> results = cir.getReturnValue();
        results.removeIf(r -> isSameTeam(owner, r.getEntity()));
    }

    private static boolean isSameTeam(Entity owner, Entity entity) {
        Team ownerTeam = owner.m_5647_();
        Team entityTeam = entity.m_5647_();
        return ownerTeam != null && entityTeam != null && ownerTeam.equals(entityTeam);
    }
}
