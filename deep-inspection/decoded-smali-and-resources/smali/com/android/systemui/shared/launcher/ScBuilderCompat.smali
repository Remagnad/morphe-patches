.class public Lcom/android/systemui/shared/launcher/ScBuilderCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final mBuilder:Landroid/view/SurfaceControl$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Builder;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    return-void
.end method

.method public constructor <init>(Landroid/view/SurfaceSession;)V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v0, p1}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    iput-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    return-void
.end method


# virtual methods
.method public build()Landroid/view/SurfaceControl;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {p0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object p0

    return-object p0
.end method

.method public setCallsite(Ljava/lang/String;)Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method

.method public setColorLayer()Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->setColorLayer()Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method

.method public setEffectLayer()Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->setEffectLayer()Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method

.method public setHidden(Z)Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceControl$Builder;->setHidden(Z)Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method

.method public setOpaque(Z)Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceControl$Builder;->setOpaque(Z)Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method

.method public setParent(Landroid/view/SurfaceControl;)Lcom/android/systemui/shared/launcher/ScBuilderCompat;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/ScBuilderCompat;->mBuilder:Landroid/view/SurfaceControl$Builder;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    return-object p0
.end method
