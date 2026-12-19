.class public final synthetic La4/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La4/w;


# instance fields
.field public final synthetic a:La4/x;

.field public final synthetic b:I

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(La4/x;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La4/u;->a:La4/x;

    iput p2, p0, La4/u;->b:I

    iput p3, p0, La4/u;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La4/u;->a:La4/x;

    iget-object v1, v0, La4/x;->e:La4/j;

    iget v2, p0, La4/u;->b:I

    iget p0, p0, La4/u;->c:I

    if-nez v1, :cond_0

    iget-object v1, v0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v3, La4/u;

    invoke-direct {v3, v0, v2, p0}, La4/u;-><init>(La4/x;II)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    int-to-float v1, v2

    int-to-float p0, p0

    const v2, 0x3f7d70a4    # 0.99f

    add-float/2addr p0, v2

    iget-object v0, v0, La4/x;->h:Lm4/c;

    invoke-virtual {v0, v1, p0}, Lm4/c;->q(FF)V

    :goto_0
    return-void
.end method
