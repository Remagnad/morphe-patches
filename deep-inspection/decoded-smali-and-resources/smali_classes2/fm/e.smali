.class public final Lfm/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lnn/e;


# instance fields
.field public final synthetic a:Landroid/widget/ImageView;

.field public final synthetic b:I

.field public final synthetic c:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;ILandroid/content/res/Resources;)V
    .locals 0

    iput-object p1, p0, Lfm/e;->a:Landroid/widget/ImageView;

    iput p2, p0, Lfm/e;->b:I

    iput-object p3, p0, Lfm/e;->c:Landroid/content/res/Resources;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lnn/x;Lnn/a0;)V
    .locals 4

    iget-object p1, p0, Lfm/e;->a:Landroid/widget/ImageView;

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p2, Lnn/a0;->m:Lnn/c0;

    check-cast v1, Lnn/b0;

    iget-object v1, v1, Lnn/b0;->i:Lxn/h;

    invoke-interface {v1}, Lxn/h;->X()Lxn/e;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Landroid/support/v4/media/j;

    const/16 v3, 0xd

    invoke-direct {v2, v3, p0, v1}, Landroid/support/v4/media/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    :try_start_1
    new-instance v1, Lfm/d;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lfm/d;-><init>(Lfm/e;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    :goto_0
    invoke-virtual {v0}, Lxn/e;->close()V

    :cond_1
    invoke-virtual {p2}, Lnn/a0;->close()V

    return-void

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lxn/e;->close()V

    :cond_2
    invoke-virtual {p2}, Lnn/a0;->close()V

    throw p0
.end method

.method public final b(Lnn/x;Ljava/io/IOException;)V
    .locals 0

    new-instance p1, Lfm/d;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lfm/d;-><init>(Lfm/e;I)V

    iget-object p0, p0, Lfm/e;->a:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
