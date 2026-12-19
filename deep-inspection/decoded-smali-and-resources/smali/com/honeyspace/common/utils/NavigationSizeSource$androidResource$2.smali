.class final Lcom/honeyspace/common/utils/NavigationSizeSource$androidResource$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/NavigationSizeSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/TaskChangerSource;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$androidResource$2;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/content/res/Resources;
    .locals 2

    .line 2
    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$androidResource$2;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$getWindowContext(Lcom/honeyspace/common/utils/NavigationSizeSource;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "android"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource$androidResource$2;->invoke()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method
