.class final Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$stackedWidgetDb$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;ZZLkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$stackedWidgetDb$2;->this$0:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/database/sqlite/SQLiteDatabase;
    .locals 2

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$stackedWidgetDb$2;->this$0:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;

    invoke-static {p0}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;->access$getContext$p(Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "stacked_widget.db"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 3
    invoke-static {p0, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$stackedWidgetDb$2;->invoke()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    return-object p0
.end method
