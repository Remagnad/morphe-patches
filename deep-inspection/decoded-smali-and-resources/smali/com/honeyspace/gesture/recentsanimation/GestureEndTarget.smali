.class public interface abstract Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->$$INSTANCE:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    return-void
.end method


# virtual methods
.method public abstract getAttachedRecents()Z
.end method

.method public abstract isLauncher()Z
.end method

.method public abstract setAttachedRecents(Z)V
.end method

.method public abstract setLauncher(Z)V
.end method
