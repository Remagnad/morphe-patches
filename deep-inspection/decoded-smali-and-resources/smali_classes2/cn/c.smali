.class public final Lcn/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/j;


# instance fields
.field public final synthetic a:I

.field public final b:Lcn/j;

.field public final c:Lum/c;


# direct methods
.method public constructor <init>(Lcn/j;Lum/c;I)V
    .locals 1

    iput p3, p0, Lcn/c;->a:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_0

    const-string p3, "keySelector"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/c;->b:Lcn/j;

    iput-object p2, p0, Lcn/c;->c:Lum/c;

    return-void

    :cond_0
    const-string p3, "transformer"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/c;->b:Lcn/j;

    iput-object p2, p0, Lcn/c;->c:Lum/c;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Lcn/c;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Lcn/b;

    iget-object v1, p0, Lcn/c;->b:Lcn/j;

    invoke-interface {v1}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object p0, p0, Lcn/c;->c:Lum/c;

    invoke-direct {v0, v1, p0}, Lcn/b;-><init>(Ljava/util/Iterator;Lum/c;)V

    return-object v0

    :goto_0
    new-instance v0, Lcn/p;

    invoke-direct {v0, p0}, Lcn/p;-><init>(Lcn/c;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
