.class public final Lcom/honeyspace/common/utils/NavigationSizeSource$3$callbacks$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/NavigationSizeSource$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3$callbacks$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "configuration"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3$callbacks$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$getDensity$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    iget p1, p1, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method
