.class public final Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final onEndCallback:Lcom/honeyspace/transition/utils/RunnableList;

.field private final options:Landroid/app/ActivityOptions;


# direct methods
.method public constructor <init>(Landroid/app/ActivityOptions;Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 1

    const-string v0, "options"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onEndCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->options:Landroid/app/ActivityOptions;

    iput-object p2, p0, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->onEndCallback:Lcom/honeyspace/transition/utils/RunnableList;

    return-void
.end method


# virtual methods
.method public final getOptions()Landroid/app/ActivityOptions;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->options:Landroid/app/ActivityOptions;

    return-object p0
.end method

.method public final toBundle()Landroid/os/Bundle;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->options:Landroid/app/ActivityOptions;

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    const-string v0, "options.toBundle()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
