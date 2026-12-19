.class public final Lcom/honeyspace/transition/datasource/RefreshRateSource$1$listner$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/datasource/RefreshRateSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/datasource/RefreshRateSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/datasource/RefreshRateSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/datasource/RefreshRateSource$1$listner$1;->this$0:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 0

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 0

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/datasource/RefreshRateSource$1$listner$1;->this$0:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    invoke-static {p0}, Lcom/honeyspace/transition/datasource/RefreshRateSource;->access$updateSingleFrameMs(Lcom/honeyspace/transition/datasource/RefreshRateSource;)V

    :cond_0
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    return-void
.end method
