.class public final Lzb/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lzb/g;


# direct methods
.method public constructor <init>(Lzb/g;)V
    .locals 0

    iput-object p1, p0, Lzb/f;->e:Lzb/g;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget-object p0, p0, Lzb/f;->e:Lzb/g;

    iget-object p0, p0, Lzb/g;->w:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p0, v1, v2, v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/intelligentPlatform/HoneySpaceScopeEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/intelligentPlatform/HoneySpaceScopeEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/intelligentPlatform/HoneySpaceScopeEntryPoint;->getHoneySpaceScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0
.end method
