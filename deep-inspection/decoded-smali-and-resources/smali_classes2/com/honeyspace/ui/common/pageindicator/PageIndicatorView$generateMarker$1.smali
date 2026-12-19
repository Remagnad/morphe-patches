.class public final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$generateMarker$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->generateMarker(I)Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$generateMarker$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public refreshPageIndicatorBorder()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$generateMarker$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$getSupportPageIndicatorBorder(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$generateMarker$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$getCurrentIndex$p(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$setActiveMarkerForMirroring(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;IZ)V

    :cond_0
    return-void
.end method
