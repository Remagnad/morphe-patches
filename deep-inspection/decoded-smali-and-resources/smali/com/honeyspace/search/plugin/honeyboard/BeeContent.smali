.class public Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final primaryText:Ljava/lang/String;

.field private final secondaryText:Ljava/lang/String;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->primaryText:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->secondaryText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getPrimaryText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->primaryText:Ljava/lang/String;

    return-object p0
.end method

.method public final getSecondaryText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->secondaryText:Ljava/lang/String;

    return-object p0
.end method

.method public final getUri()Landroid/net/Uri;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method public final setUri(Landroid/net/Uri;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->uri:Landroid/net/Uri;

    return-void
.end method
