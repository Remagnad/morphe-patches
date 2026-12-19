.class final synthetic Lcom/honeyspace/ui/common/parser/DataParser$updateInstallPackage$1;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/parser/DataParser;->updateInstallPackage()Ljava/util/HashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/j;",
        "Lum/e;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 6

    const/4 v1, 0x2

    const-class v3, Lcom/honeyspace/ui/common/InstallSessionHelper;

    const-string v4, "addSessionInfoToCache"

    const-string v5, "addSessionInfoToCache(Lcom/honeyspace/sdk/source/entity/PackageKey;Landroid/content/pm/PackageInstaller$SessionInfo;)V"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageKey;

    check-cast p2, Landroid/content/pm/PackageInstaller$SessionInfo;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser$updateInstallPackage$1;->invoke(Lcom/honeyspace/sdk/source/entity/PackageKey;Landroid/content/pm/PackageInstaller$SessionInfo;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/sdk/source/entity/PackageKey;Landroid/content/pm/PackageInstaller$SessionInfo;)V
    .locals 1

    const-string v0, "p0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p1"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/InstallSessionHelper;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/InstallSessionHelper;->addSessionInfoToCache(Lcom/honeyspace/sdk/source/entity/PackageKey;Landroid/content/pm/PackageInstaller$SessionInfo;)V

    return-void
.end method
