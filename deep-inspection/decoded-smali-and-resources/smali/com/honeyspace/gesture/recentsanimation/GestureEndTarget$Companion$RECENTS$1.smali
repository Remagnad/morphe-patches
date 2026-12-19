.class public final Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field private attachedRecents:Z

.field private isLauncher:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;->isLauncher:Z

    iput-boolean v0, p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;->attachedRecents:Z

    return-void
.end method


# virtual methods
.method public getAttachedRecents()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;->attachedRecents:Z

    return p0
.end method

.method public isLauncher()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;->isLauncher:Z

    return p0
.end method

.method public setAttachedRecents(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;->attachedRecents:Z

    return-void
.end method

.method public setLauncher(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;->isLauncher:Z

    return-void
.end method
