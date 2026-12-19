.class public final Lcn/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/j;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcn/j;Ljava/util/Comparator;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcn/i;->a:I

    .line 1
    iput-object p1, p0, Lcn/i;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcn/i;->c:Ljava/lang/Object;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lum/c;Lgf/a;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcn/i;->a:I

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcn/i;->b:Ljava/lang/Object;

    iput-object p1, p0, Lcn/i;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ly0/b1;Ln8/b;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lcn/i;->a:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Lcn/i;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcn/i;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Lcn/i;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcn/i;->b:Ljava/lang/Object;

    check-cast v0, Lcn/j;

    invoke-static {v0}, Lcn/m;->I0(Lcn/j;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object p0, p0, Lcn/i;->c:Ljava/lang/Object;

    check-cast p0, Ljava/util/Comparator;

    invoke-static {v0, p0}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :pswitch_1
    new-instance v0, Lcn/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcn/h;-><init>(Lcn/i;I)V

    return-object v0

    :goto_0
    new-instance v0, Lcn/h;

    invoke-direct {v0, p0}, Lcn/h;-><init>(Lcn/i;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
