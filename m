Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093764;
	b=lk1Nr4WN2dgx2JpJLfbgBQvzl385fb+FpOYyv3btHaIPuFemAIVH6xT8eWKYiZlbXOCc
	 dfju+PPyNkTHVaYGvPARt/4cewhZ784FTVb7kLUVbKF3MJNHqI4lLzKWePKbqMR/fob4B
	 21Op0hciMaFTZwFuM9k4NrfVQa+p4VAF2gZhL+zQtpuLpCX5CkrrhBGlP6Zs+A9Lb9Pdj
	 bltbQEIVhg5lcBuSeuZLieyvo9ujRGCUYgVBzTjzc5UWh8XTeq2gEX9xrXNnMZ94hjheO
	 ccVe8+619qUU69lLMs7aEDvO7nuR52sqVDudlku+UrpBmc69b493pGHDep70BFC/5Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
	b=WemmKmrPaqEOQjDreIlQXAtRhD70m715+v3nuKdRXWp0bK1UeUdgwHPIp8mvGe11z0KS
	 tTv2ohyIEiUudOyAcCGUfTBsaH4FEHfte3DlfplcsUaz67ZCCUYDtJ3OP7B2HzGNgC8eD
	 +xiE9jFtyJ9Zvu0jZcK1HDNnjXO5HmyL2+YUchpdzvZ8UsX3ESD0Hp9VZzoNJkOmt7AB6
	 ZritvxCz5vDvSkcHWhHUqe6G67DIO9HU44kSo82fghmHePink9eH9pEyaWO4R/e9wK9r6
	 bq1g5O/eghxoz3eqfXS1Yk1qWux2syEeeRb2ek8YVcWxkZqRWj2oYKKXr6cbNEd97Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIqK9+Zh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD77F606A31A
	for <dmaengine@vger.kernel.org>; Tue,  1 Dec 2026 02:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD77F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIqK9+Zh
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so10529705e9.1
        for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 18:56:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093762; cv=none;
        d=google.com; s=arc-20260327;
        b=J98DlB82/LvJFpX88f/2NHk2+68DtbqSKYf74B5JhtxwNHIwUI+MVbP8+On6ZqE6Cs
         hggqKabkCF+qzoAiA9fWD/GqrFAMddrMBj8xnxSuWvUiEJEYEre5nAOGFBamfMwPzkDS
         +pLIT0pYAF2xYQ5Hr4jy2QQq3OL5H18RmoJ7Bbd5K5dgKhSN09+Va1rr0FC4R33SKI5e
         2oVMMVKAvaNOsrdR0jCjQU6wPFtNZO2ZbbY7rdw+lws/aQyg6GZ7kurwrNXzIyOfsQxD
         yHQuXT+Sfi17S3cXEUh4U3D0N/ph9mQwbmilDHqzGUezHskgIhpbqK+JcRZtkPc77xFY
         4DVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
        fh=j5N3Ym+93CH35PnR+ArUj7j86j+q/rr/aJFpm8cCyR0=;
        b=GkCaWnUTVq+DUO5V9YkMWL8CVvpY49DgHuzgjw2cSTTJGd5WKAz2zCtG8H1iRtcn2b
         ZEoR+/E31fYEs+TQVaOwvdIkGTcCBxHllEQA77bS5qRp7aPhq+Ctu7aDHLWQRtJt8CM4
         ik9eioFl9JKw8rsNOgY9q3R5/Skv7JQK3AqsdThkzP87GPkrG9WxvYdBp2wtNeLTJmR1
         m/c+HbWXxQ2QDdQVqfVB08VwiEQthTd7Nv9lGVGNmQT5ze0+x8eX3qq2P61Df/XEDKmK
         iDxesZI8OyIne7WR21eDgqnoZtGMTPoA18B0YA/wsaVT2Ksl12i7jfA90oxcN90Onl5a
         PM1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093762; x=1796698562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
        b=PIqK9+Zhy73tW+2KKEUyVyeCBy86hajBIa/oMn2+2fLIOhDkvUhp3ZM62sd8XC3qSh
         Fco19ZsliUOGD3w48QPPXWgNwfPFWFoeU0tZ8WKdgzP+YtZm2GtqURftgtL0256aTPO4
         hOJIy3aiFXRxlSTNJp+xQbS4Hvsf7CI5GeIME5lGmtZi4FY1Hq21KZJO5dFz1G2cZ9G6
         0wV6KLp/faR+sFHL06Is2K82xU9rjwiPXMY1rkBA3tXDlzyps0cIqXR9Pi7v6GtmRNw1
         Sy3OkhxdYL7t/xiid19cnk13hQhRul3sB9HQwsBRb+Lb0EoZIScClYM50iihH9dIjFDL
         oxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093762; x=1796698562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
        b=SmKRdSRzn/eibYkBiSTW3N5nYnKdf95e3OxSljgC/J1EamDg5kwZYPDIrhCvIO8ph1
         d4in4qVFUc1bXv632Szxs9CsaBRVpee+TmsW0e9YhXMF4rZWWfcgkPY1Cw2MSRODGIBx
         LXU7oo0atUhcQICXhQpbXuZQ+1Txv3YNbgBA/Egdr9mLVl+4lCA2M5ICNChVxO8pTm7o
         aYjeNbKpWyeZWrCeAl3fd45WHeb5RbndYxAZ5uQxKHJg0/06ZxB0uoAqh8IJT69apFnr
         WLutNFGAdXsErLSeer/ZPhBR5N8Qjsbh2Mz5tWsSDaZ5iWmsCcoIXwv1LoujCsuUOm5z
         kGdw==
X-Forwarded-Encrypted: i=1; AL+hErGwxBye7kNRfTJLtgPfvWNv44cB34D0N00AlVqZAPN+efyQvwTjS9FfmupCiZ9L/87V1sV389LWGcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8majuKesCjZsQu184gl1kYCgHocCcLETrlJt/L87+xb+K1U+rg
	XZdB02h9T2xXRcIFqhDvgWg7EcTZbnqXWGrMInj1bdflEHikgHtozd+VPnT1xIYnrzxIuvtMSg3
	jL60STb8jDO6Bvg4LLD86BSVHBRkqHJc=
X-Gm-Gg: AZFdTZcbPFyUcM3bBwFQnvsdlSXNA1jeynUmIw5UNm0Wr/8zh9n3ImzZLC9GPxGRcw+
	eO7iFSwUk0VTUE72xIczuj0knG8TC+RHuXzaSe34q6QHHuVrPiIxUarzLmmvQq86fPnNZ/oczAQ
	45dS48cOtnhZbauecpaYcRHTfusSYG+lrR4hyo6qe7aS6kOUKctLh4CVxlvaVEWGYQpyiKtwStE
	9iWZndjKeIJSUxdXBxd0ABdvXiugkNPVqfwqHjpZL3Z/bc/+bFnyvxYB59aMs8gsQiXVOXz1aMs
	7zPhljOe+Hq+FrKUdPJJFL3vClZJYGd7QDSuPIJHDX0fb0EcGYtXUkplkxFFY8NPSxFH7BwYgv6
	qyn++oXk1Tz/6K6eTx+sMZDyjo6QXSNzKLaNzyuL58wi2INZ/QQjTmWWg6g==
X-Received: by 2002:a05:6000:2210:b0:4aa:8fc3:28fc with SMTP id
 ffacd0b85a97d-4abad0dedc8mr71816504f8f.1.1796093761921; Mon, 30 Nov 2026
 18:56:01 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125113553.94215-1-ziyuzhang201@gmail.com> <19b9c24d-cc88-4e7d-a330-e98acf20503e@intel.com>
In-Reply-To: <19b9c24d-cc88-4e7d-a330-e98acf20503e@intel.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Tue, 1 Dec 2026 10:55:50 +0800
X-Gm-Features: Aa3M54ogtRVQb8AAKCekoECPSNYaQfjr09VpcPRhgr8qEN8OB75YtILkJoHGs0c
Message-ID: <CACPoYJyGtvWAsGPJCiHr4UJzN=PRA+EcvNxGBArAXq4Q54im8g@mail.gmail.com>
Subject: Re: [PATCH] dmaengine: idxd: Fix deadlock on interrupt handle revocation
To: Dave Jiang <dave.jiang@intel.com>
Cc: vinicius.gomes@intel.com, vkoul@kernel.org, Frank.Li@kernel.org, 
	kevin.tian@intel.com, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 00:13, Dave Jiang <dave.jiang@intel.com> wrote:
>
>
>
> On 11/25/26 4:35 AM, Ziyu Zhang wrote:
> > idxd_misc_thread() is the threaded handler of the misc MSI-X vector and
> > the only context that completes idxd device commands: it calls
> > complete(idxd->cmd_done) for IDXD_INTC_CMD.  On an
> > IDXD_INTC_INT_HANDLE_REVOKED interrupt it allocated a work item with
> > GFP_ATOMIC and, if that allocation failed, called idxd_wqs_quiesce()
> > inline to fall back.  The quiesce takes wq_lock of every enabled kernel
> > work queue, so the misc thread can block there behind a command
> > submitter that holds wq_lock and waits for cmd_done, which only the
> > misc thread can complete.  Nothing bounds that wait.
> >
> > This potential deadlock was found by our experimental static analysis
> > tool, which analyzes lock usage and completion-based synchronization.
> >
> > Embed the work item in struct idxd_device and queue it unconditionally,
> > removing the allocation and its synchronous quiesce fallback.
> >
> > Revokes received while the work is pending are coalesced; the queued
> > work refreshes all valid interrupt handles. A revoke received while the
> > work is running can queue another execution to refresh handles that
> > have already been processed. Reusing the same work item on the same
> > workqueue also serialises revoke handling.
> >
> > Fixes: 56fc39f5a367 ("dmaengine: idxd: handle interrupt handle revoked event")
> > Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
>
> Looks reasonable to me. Were you able to test this?

Hi Dave,

Thanks for the review. I found the potential deadlock with our experimental
static analysis tool. I don't have access to a setup that can exercise the
interrupt handle revocation path, so I haven't run any runtime tests.

I posted v2 before your reply. It updates the revoke work initialization
and IRQ teardown handling:

https://lore.kernel.org/r/20261125133123.98687-1-ziyuzhang201@gmail.com

Thanks,
Ziyu



>
> DJ
>
>
> > ---
> >  drivers/dma/idxd/idxd.h |  2 ++
> >  drivers/dma/idxd/init.c |  1 +
> >  drivers/dma/idxd/irq.c  | 27 ++++-----------------------
> >  3 files changed, 7 insertions(+), 23 deletions(-)
> >
> > diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> > index ce78b9a7c641..03a73da22596 100644
> > --- a/drivers/dma/idxd/idxd.h
> > +++ b/drivers/dma/idxd/idxd.h
> > @@ -366,6 +366,7 @@ struct idxd_device {
> >       struct idxd_dma_dev *idxd_dma;
> >       struct workqueue_struct *wq;
> >       struct work_struct work;
> > +     struct work_struct int_handle_revoke_work;
> >
> >       struct idxd_pmu *idxd_pmu;
> >
> > @@ -762,6 +763,7 @@ int idxd_load_iaa_device_defaults(struct idxd_device *idxd);
> >
> >  /* device interrupt control */
> >  irqreturn_t idxd_misc_thread(int vec, void *data);
> > +void idxd_int_handle_revoke(struct work_struct *work);
> >  irqreturn_t idxd_wq_thread(int irq, void *data);
> >  void idxd_mask_error_interrupts(struct idxd_device *idxd);
> >  void idxd_unmask_error_interrupts(struct idxd_device *idxd);
> > diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> > index 4b827a329756..f3ade8036ddb 100644
> > --- a/drivers/dma/idxd/init.c
> > +++ b/drivers/dma/idxd/init.c
> > @@ -108,6 +108,7 @@ static int idxd_setup_interrupts(struct idxd_device *idxd)
> >       }
> >       dev_dbg(dev, "Enabled %d msix vectors\n", msixcnt);
> >
> > +     INIT_WORK(&idxd->int_handle_revoke_work, idxd_int_handle_revoke);
> >
> >       ie = idxd_get_ie(idxd, 0);
> >       ie->vector = pci_irq_vector(pdev, 0);
> > diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> > index 6a25e1fd0e62..6d3355ce88f7 100644
> > --- a/drivers/dma/idxd/irq.c
> > +++ b/drivers/dma/idxd/irq.c
> > @@ -24,11 +24,6 @@ struct idxd_resubmit {
> >       struct idxd_desc *desc;
> >  };
> >
> > -struct idxd_int_handle_revoke {
> > -     struct work_struct work;
> > -     struct idxd_device *idxd;
> > -};
> > -
> >  static void idxd_device_reinit(struct work_struct *work)
> >  {
> >       struct idxd_device *idxd = container_of(work, struct idxd_device, work);
> > @@ -127,17 +122,15 @@ static void idxd_abort_invalid_int_handle_descs(struct idxd_irq_entry *ie)
> >       }
> >  }
> >
> > -static void idxd_int_handle_revoke(struct work_struct *work)
> > +void idxd_int_handle_revoke(struct work_struct *work)
> >  {
> > -     struct idxd_int_handle_revoke *revoke =
> > -             container_of(work, struct idxd_int_handle_revoke, work);
> > -     struct idxd_device *idxd = revoke->idxd;
> > +     struct idxd_device *idxd =
> > +             container_of(work, struct idxd_device, int_handle_revoke_work);
> >       struct pci_dev *pdev = idxd->pdev;
> >       struct device *dev = &pdev->dev;
> >       int i, new_handle, rc;
> >
> >       if (!idxd->request_int_handles) {
> > -             kfree(revoke);
> >               dev_warn(dev, "Unexpected int handle refresh interrupt.\n");
> >               return;
> >       }
> > @@ -216,7 +209,6 @@ static void idxd_int_handle_revoke(struct work_struct *work)
> >                       udelay(100);
> >               idxd_int_handle_revoke_drain(ie);
> >       }
> > -     kfree(revoke);
> >  }
> >
> >  static void idxd_evl_fault_work(struct work_struct *work)
> > @@ -504,20 +496,9 @@ irqreturn_t idxd_misc_thread(int vec, void *data)
> >       }
> >
> >       if (cause & IDXD_INTC_INT_HANDLE_REVOKED) {
> > -             struct idxd_int_handle_revoke *revoke;
> > -
> >               val |= IDXD_INTC_INT_HANDLE_REVOKED;
> >
> > -             revoke = kzalloc_obj(*revoke, GFP_ATOMIC);
> > -             if (revoke) {
> > -                     revoke->idxd = idxd;
> > -                     INIT_WORK(&revoke->work, idxd_int_handle_revoke);
> > -                     queue_work(idxd->wq, &revoke->work);
> > -
> > -             } else {
> > -                     dev_err(dev, "Failed to allocate work for int handle revoke\n");
> > -                     idxd_wqs_quiesce(idxd);
> > -             }
> > +             queue_work(idxd->wq, &idxd->int_handle_revoke_work);
> >       }
> >
> >       if (cause & IDXD_INTC_CMD) {
>
