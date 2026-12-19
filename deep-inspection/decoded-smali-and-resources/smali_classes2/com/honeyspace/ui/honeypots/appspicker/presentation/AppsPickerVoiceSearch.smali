.class public final Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;
.super Landroidx/appcompat/widget/AppCompatImageButton;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final j:Ljava/lang/String;

.field public k:Lcom/honeyspace/sdk/HoneySystemController;

.field public l:I

.field public final m:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "VoiceSearchIcon"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->j:Ljava/lang/String;

    const/4 p2, 0x1

    iput p2, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->l:I

    const/16 p2, 0xe

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->m:Lmm/j;

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;)V
    .locals 11

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->getGlobalVoiceRecognitionIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/Activity;

    const/16 v2, 0x259

    const/4 v3, 0x0

    const v4, 0x7f130034

    :try_start_0
    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {v1, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Launcher does not have the permission to launch "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    invoke-static {v1, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v0, "context"

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->l:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "706"

    :goto_1
    move-object v3, p0

    goto :goto_2

    :cond_0
    sget-object p0, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AppPickerUtils;->isHomeFolder()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "305"

    goto :goto_1

    :cond_1
    const-string p0, "405"

    goto :goto_1

    :goto_2
    sget-object p0, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AppPickerUtils;->isFolderOpened()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "3042"

    goto :goto_3

    :cond_2
    const-string p0, "3052"

    :goto_3
    move-object v4, p0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method private final getGlobalVoiceRecognitionIntent()Landroid/content/Intent;
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "ro.csc.country_code"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "China"

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->getGoogleVoiceIntent()Landroid/content/Intent;

    move-result-object p0

    const-wide/32 v1, 0x10000

    invoke-static {v1, v2}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :cond_1
    :goto_0
    const/4 p0, 0x5

    const-string v0, "android.speech.extra.MAX_RESULTS"

    if-eqz v3, :cond_2

    new-instance v1, Landroid/content/Intent;

    const-string v2, "samsung.honeyboard.honeyvoice.action.RECOGNIZE_SPEECH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "samsung.honeyboard.extra.RESULTS"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_1

    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.speech.extra.PROMPT"

    const-string v3, "Speak now"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.speech.extra.LANGUAGE_MODEL"

    const-string v3, "free_form"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :goto_1
    return-object v1
.end method

.method private final getGoogleVoiceIntent()Landroid/content/Intent;
    .locals 2

    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.speech.extra.LANGUAGE_MODEL"

    const-string v1, "free_form"

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onFinishInflate()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    new-instance v0, Le2/a;

    const/16 v1, 0x11

    invoke-direct {v0, v1, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final setAppsPickerMode(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->l:I

    return-void
.end method

.method public final setSystemController(Lcom/honeyspace/sdk/HoneySystemController;)V
    .locals 1

    const-string v0, "honeySystemController"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->k:Lcom/honeyspace/sdk/HoneySystemController;

    return-void
.end method
