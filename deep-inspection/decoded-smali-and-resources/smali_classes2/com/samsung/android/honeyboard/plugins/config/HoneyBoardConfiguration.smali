.class public Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;
    }
.end annotation


# instance fields
.field private mCurrentLanguageCode:Ljava/lang/String;

.field private mEditorContentType:I

.field private mEditorImeOptions:I

.field private mEditorInputType:I

.field private mEditorMimeType:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mEditorPackageName:Ljava/lang/String;

.field private mEditorPrivateOptions:Ljava/lang/String;

.field private mInputBindingUid:I

.field private mInputConnectionIndex:I

.field private mInputRange:I

.field private mInputType:I

.field private mIsCoverDisplayMode:Z

.field private mIsDexDesktopDisplay:Z

.field private mIsDexMode:Z

.field private mIsDexPhoneDisplay:Z

.field private mIsDexStandaloneMode:Z

.field private mIsKnoxMode:Z

.field private mMetaDataFlags:I

.field private mSelectedLanguagesCode:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mThemeType:I

.field private mToken:I

.field private mViewExpandStatus:Ljava/lang/String;

.field private mViewType:I


# direct methods
.method private constructor <init>(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$000(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mToken:I

    .line 4
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$100(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexMode:Z

    .line 5
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$200(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexPhoneDisplay:Z

    .line 6
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$300(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexDesktopDisplay:Z

    .line 7
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$400(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexStandaloneMode:Z

    .line 8
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$500(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsKnoxMode:Z

    .line 9
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$600(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsCoverDisplayMode:Z

    .line 10
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$700(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mCurrentLanguageCode:Ljava/lang/String;

    .line 11
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$800(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mThemeType:I

    .line 12
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$900(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputType:I

    .line 13
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1000(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mViewType:I

    .line 14
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1100(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputRange:I

    .line 15
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1200(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorPackageName:Ljava/lang/String;

    .line 16
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1300(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorInputType:I

    .line 17
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1400(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorImeOptions:I

    .line 18
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1500(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorPrivateOptions:Ljava/lang/String;

    .line 19
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1600(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorMimeType:Ljava/util/List;

    .line 20
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1700(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mSelectedLanguagesCode:Ljava/util/List;

    .line 21
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1800(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorContentType:I

    .line 22
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$1900(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputBindingUid:I

    .line 23
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$2000(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mMetaDataFlags:I

    .line 24
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$2100(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputConnectionIndex:I

    .line 25
    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;->access$2200(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mViewExpandStatus:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$1;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;-><init>(Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration$Builder;)V

    return-void
.end method


# virtual methods
.method public getCurrentLanguageCode()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mCurrentLanguageCode:Ljava/lang/String;

    return-object p0
.end method

.method public getEditorContentType()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorContentType:I

    return p0
.end method

.method public getEditorImeOptions()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorImeOptions:I

    return p0
.end method

.method public getEditorInputType()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorInputType:I

    return p0
.end method

.method public getEditorMimeType()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorMimeType:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getEditorPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getEditorPrivateOptions()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mEditorPrivateOptions:Ljava/lang/String;

    return-object p0
.end method

.method public getInputBindingUid()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputBindingUid:I

    return p0
.end method

.method public getInputConnectionIndex()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputConnectionIndex:I

    return p0
.end method

.method public getInputRange()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputRange:I

    return p0
.end method

.method public getInputType()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mInputType:I

    return p0
.end method

.method public getMetaDataFlags()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mMetaDataFlags:I

    return p0
.end method

.method public getSelectedLanguagesCode()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mSelectedLanguagesCode:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getThemeType()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mThemeType:I

    return p0
.end method

.method public getToken()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mToken:I

    return p0
.end method

.method public getViewExpandStatus()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mViewExpandStatus:Ljava/lang/String;

    return-object p0
.end method

.method public getViewType()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mViewType:I

    return p0
.end method

.method public isCoverDisplayMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsCoverDisplayMode:Z

    return p0
.end method

.method public isDexDesktopDisplay()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexDesktopDisplay:Z

    return p0
.end method

.method public isDexMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexMode:Z

    return p0
.end method

.method public isDexPhoneDisplay()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexPhoneDisplay:Z

    return p0
.end method

.method public isDexStandaloneMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsDexStandaloneMode:Z

    return p0
.end method

.method public isKnoxMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->mIsKnoxMode:Z

    return p0
.end method
