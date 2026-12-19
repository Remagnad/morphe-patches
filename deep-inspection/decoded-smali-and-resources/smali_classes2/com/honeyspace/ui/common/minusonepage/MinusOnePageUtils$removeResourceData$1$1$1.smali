.class final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$removeResourceData$1$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->removeResourceData(Landroid/content/ComponentName;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $componentName:Landroid/content/ComponentName;


# direct methods
.method public constructor <init>(Landroid/content/ComponentName;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$removeResourceData$1$1$1;->$componentName:Landroid/content/ComponentName;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/Boolean;
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$removeResourceData$1$1$1;->$componentName:Landroid/content/ComponentName;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$removeResourceData$1$1$1;->invoke(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
