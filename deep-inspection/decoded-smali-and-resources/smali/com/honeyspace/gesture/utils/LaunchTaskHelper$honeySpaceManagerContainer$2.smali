.class final Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySpaceManagerContainer$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/utils/LaunchTaskHelper;-><init>(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySpaceManagerContainer$2;->this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lh8/y2;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySpaceManagerContainer$2;->this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    invoke-static {p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->access$getHoneySpaceManagerContainerProvider$p(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)Ljavax/inject/Provider;

    move-result-object p0

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/y2;

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySpaceManagerContainer$2;->invoke()Lh8/y2;

    move-result-object p0

    return-object p0
.end method
