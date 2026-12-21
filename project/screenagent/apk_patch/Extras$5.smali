.class Lcom/freebuff/screenagent/Extras$5;
.super Ljava/lang/Object;
.source "Extras.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/Extras;->decorateMessage(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private open:Z

.field final synthetic val$more:Landroid/widget/TextView;

.field final synthetic val$text:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 147
    iput-object p1, p0, Lcom/freebuff/screenagent/Extras$5;->val$text:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/freebuff/screenagent/Extras$5;->val$more:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 150
    iget-boolean v0, p0, Lcom/freebuff/screenagent/Extras$5;->open:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/freebuff/screenagent/Extras$5;->open:Z

    .line 151
    iget-object v1, p0, Lcom/freebuff/screenagent/Extras$5;->val$text:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/freebuff/screenagent/Extras$5;->open:Z

    if-eqz v0, :cond_1

    const v0, 0x7fffffff

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 152
    iget-object v1, p0, Lcom/freebuff/screenagent/Extras$5;->val$text:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/freebuff/screenagent/Extras$5;->open:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 153
    iget-object v1, p0, Lcom/freebuff/screenagent/Extras$5;->val$more:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/freebuff/screenagent/Extras$5;->open:Z

    if-eqz v0, :cond_3

    const-string v0, "Show less"

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    return-void

    .line 150
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 151
    :cond_1
    const/16 v0, 0xc

    goto :goto_1

    .line 152
    :cond_2
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    goto :goto_2

    .line 153
    :cond_3
    const-string v0, "Show more"

    goto :goto_3
.end method
