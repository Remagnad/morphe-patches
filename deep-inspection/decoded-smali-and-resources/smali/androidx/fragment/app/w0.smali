.class public final Landroidx/fragment/app/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/fragment/app/v0;


# instance fields
.field public final a:I

.field public final b:I

.field public final synthetic c:Landroidx/fragment/app/x0;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/x0;I)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/w0;->c:Landroidx/fragment/app/x0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Landroidx/fragment/app/w0;->a:I

    const/4 p1, 0x1

    iput p1, p0, Landroidx/fragment/app/w0;->b:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .locals 6

    iget-object v0, p0, Landroidx/fragment/app/w0;->c:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->y:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    iget v1, p0, Landroidx/fragment/app/w0;->a:I

    if-gez v1, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/x0;->P()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Landroidx/fragment/app/w0;->c:Landroidx/fragment/app/x0;

    const/4 v3, 0x0

    iget v4, p0, Landroidx/fragment/app/w0;->a:I

    iget v5, p0, Landroidx/fragment/app/w0;->b:I

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Landroidx/fragment/app/x0;->R(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method
