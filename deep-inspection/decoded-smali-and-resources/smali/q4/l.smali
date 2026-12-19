.class public final Lq4/l;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/android/homescreen/settings/BnrSetupActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/BnrSetupActivity;)V
    .locals 0

    iput-object p1, p0, Lq4/l;->e:Lcom/android/homescreen/settings/BnrSetupActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object p0, p0, Lq4/l;->e:Lcom/android/homescreen/settings/BnrSetupActivity;

    iget-object p0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p0, v1, v2, v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lj8/u;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj8/u;

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-object p0

    :cond_0
    const-string p0, "generatedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
