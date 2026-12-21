.class Lcom/freebuff/screenagent/Extras$1;
.super Ljava/lang/Object;
.source "Extras.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/Extras;->addSettings(Landroid/content/Context;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ids:[I

.field final synthetic val$modes:[Ljava/lang/String;

.field final synthetic val$p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>([ILandroid/content/SharedPreferences;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 73
    iput-object p1, p0, Lcom/freebuff/screenagent/Extras$1;->val$ids:[I

    iput-object p2, p0, Lcom/freebuff/screenagent/Extras$1;->val$p:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/freebuff/screenagent/Extras$1;->val$modes:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 4

    .prologue
    .line 75
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    .line 76
    iget-object v1, p0, Lcom/freebuff/screenagent/Extras$1;->val$ids:[I

    aget v1, v1, v0

    if-ne v1, p2, :cond_0

    iget-object v1, p0, Lcom/freebuff/screenagent/Extras$1;->val$p:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "mode"

    iget-object v3, p0, Lcom/freebuff/screenagent/Extras$1;->val$modes:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 77
    :cond_1
    return-void
.end method
