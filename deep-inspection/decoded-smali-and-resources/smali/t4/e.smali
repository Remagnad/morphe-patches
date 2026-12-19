.class public final Lt4/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/android/launcher3/LauncherFacadeProviderID;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/LauncherFacadeProviderID;)V
    .locals 0

    iput-object p1, p0, Lt4/e;->e:Lcom/android/launcher3/LauncherFacadeProviderID;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object p0, p0, Lt4/e;->e:Lcom/android/launcher3/LauncherFacadeProviderID;

    iget-object p0, p0, Lcom/android/launcher3/LauncherFacadeProviderID;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lu4/w0;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lu4/w0;

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    return-object p0
.end method
