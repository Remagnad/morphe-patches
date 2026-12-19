.class public final synthetic Lrk/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:Lrk/f;

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(Lrk/f;Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrk/e;->e:Lrk/f;

    iput-object p2, p0, Lrk/e;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    iput p3, p0, Lrk/e;->i:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lrk/e;->e:Lrk/f;

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lrk/e;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    const-string v1, "$fromRecentItem"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lrk/f;->j:Lqk/d;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lqk/d;->a:Leb/x;

    if-eqz p1, :cond_0

    iget p0, p0, Lrk/e;->i:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v1, "Recent"

    invoke-virtual {p1, v0, v1, p0}, Leb/x;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
