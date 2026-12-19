.class public final Lcom/honeyspace/search/plugin/honeyboard/GalleryBeeContent;
.super Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lc9/l;)V
    .locals 1

    const-string v0, "content"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p1, p1, Lc9/i0;->g:Landroid/net/Uri;

    const/4 v0, 0x0

    .line 3
    invoke-direct {p0, p1, v0, v0}, Lcom/honeyspace/search/plugin/honeyboard/GalleryBeeContent;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
