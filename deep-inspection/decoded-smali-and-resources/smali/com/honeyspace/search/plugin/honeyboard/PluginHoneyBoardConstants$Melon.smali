.class public final Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Melon"
.end annotation


# static fields
.field public static final CONTENTS_CATEGORY_ALBUM:Ljava/lang/String; = "album"

.field public static final CONTENTS_CATEGORY_ARTIST:Ljava/lang/String; = "artist"

.field public static final CONTENTS_CATEGORY_SONG:Ljava/lang/String; = "song"

.field public static final INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;

    invoke-direct {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;-><init>()V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;->INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
