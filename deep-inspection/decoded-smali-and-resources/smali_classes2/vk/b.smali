.class public final Lvk/b;
.super Lg/b;
.source "SourceFile"


# static fields
.field public static final a:Landroid/net/Uri;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "content://com.samsung.app.honeyspace.edge.history.cocktailprovider/handler_size_history"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lvk/b;->a:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lg/b;-><init>(Lg/a;)V

    return-void
.end method


# virtual methods
.method public final f()Landroid/net/Uri;
    .locals 0

    sget-object p0, Lvk/b;->a:Landroid/net/Uri;

    return-object p0
.end method

.method public final h()I
    .locals 0

    const/16 p0, 0x14

    return p0
.end method

.method public final j()Ljava/lang/String;
    .locals 0

    const-string p0, "handler_size_history"

    return-object p0
.end method

.method public final k()Ljava/lang/String;
    .locals 0

    const-string p0, "updateHandlerSizeHistory"

    return-object p0
.end method
