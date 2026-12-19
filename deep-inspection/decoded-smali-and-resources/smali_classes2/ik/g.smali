.class public final Lik/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lik/f;


# instance fields
.field public final a:Lyj/b;


# direct methods
.method public constructor <init>(Lyj/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lik/g;->a:Lyj/b;

    return-void
.end method


# virtual methods
.method public final getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    iget-object p0, p0, Lik/g;->a:Lyj/b;

    iget v0, p0, Lyj/b;->h:I

    iget-object v1, p0, Lyj/b;->k:Landroid/content/ComponentName;

    iget-boolean v2, p0, Lyj/b;->l:Z

    iget p0, p0, Lyj/b;->j:I

    invoke-static {p1, v0, v1, v2, p0}, Lhi/a;->w(Landroid/content/Context;ILandroid/content/ComponentName;ZI)Landroid/graphics/Bitmap;

    move-result-object p0

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public final getUid()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lik/g;->a:Lyj/b;

    invoke-virtual {p0}, Lyj/b;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PanelInfoLoaderIcon{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lik/g;->a:Lyj/b;

    invoke-virtual {p0}, Lyj/b;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
