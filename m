Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796008688;
	b=llBywmI1OT3vEanssy7Tg7zUlWbj56uAdq7hUTE0p8owcZ5VrQa1XAr/cV367tB7eNT3
	 SsGD4MoxaHLtrwp7s30lyLhnBjOD5xXlrv9L0LddY7BYh+lIh6y/BEWx5rPDtICQ2tnP6
	 JnPd4S+Pbkk06I9MZfJGnwcfWU9G59WYTj7rYW9gDalt65E5eFYGpqUPGoumrf4P37z5K
	 PEwkNAcwlPAXFJvjtWAo6l1GI7BV9r/C+UwX7lnG/P4WlNJNgqUHmFUjZxTEZd4ttVyQO
	 iJvozMT8uaImdLtC/fBLecyo+2Z4OHCwL/38yn0GL507xhBL+FF2caS52Msc4qil/BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008688;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=40ymAHpYLnTBn6ng8ImezszqahH2ijm3glJoXGKSbyM=;
	b=MmjrvShbYJnPtGHEA854WaAxs/3HG4d0sQFJvCV8A/eeLJcInJE6IQUV01jjOS7UGwAr
	 ZEVZYiwyvzoFg53Hqy+60mTA4UF3lGBCtjPiEma5XrotVqRPJdeoqwNauhgf5Tz+UgdYA
	 yGENjlQS16UFHrQHMO+N6xznBUvvUYNPimF3kepxgZTDl1H/7VbRwEnED6heo3Znos/rW
	 k29/9wNex+3Z48Qf629QMjPLaXnMYwIQ+e6L8iKWDOjWmTqrcCeelSDjM53zlzsGZSmYZ
	 OvDhdcJc3THlYK2koQuuK0pTJ4J948kICMpgv86M7yvIsSJZRm6UoGn0YaFgPt6sIlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.77
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023077.outbound.protection.outlook.com [40.107.44.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1D1606A32A;
	Mon, 30 Nov 2026 03:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1D1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vgIwXEPjpk7j5HnBvRYe/Yes9ADxe+gGHSMjHxVOypdU7bwPQWsAszf3qe1C2bp4ahEhDersCDJNYAPHNqFPCRk2cRIbjrqXYzBkNkhX3NYMw5IB5oFCWtXKbOZhM5Kdju/uWVUkIkOCUIx+AOhJaRs4VHrIXTwCl8ShyzMOxUIMDuZGmFGdHTJTp9OMoGcf04ixtt6jgc/SYFDPbgZS9DucR8v1BM8iGbAVmD61YrvwwwGp+bUpU4mqSchBXREq7NEed4qeN+sNOmmy/uZ9Zr8IUwsYlV6Kwz80ABpjL40pn0vLpcjaKIdD1N/qZPHot2y6qschNW4HQaF94hIRGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=40ymAHpYLnTBn6ng8ImezszqahH2ijm3glJoXGKSbyM=;
 b=iHTXrKUtxmsrKg9iXlZtPEEg3JGF+92cJPN1ZQcHe3Wf6Wj4CktlVNF0b/WdnoteUfnUQhb2rtztiihTeCHa7OCZqWGv3A6f8gdPdfbaqtV1VTp9/bq9VXh6sy9sawoULikXbuDq8c87NRd0fBjIV6p2CFpMMG/drYQ0OyXa5DZacUZpJMajgtjBiL2FkMjFnd6ErBekeZyd9xrQDxKdVkR7+9SWeYrv4Dj+p6nZN1dv6+mwSEmL0cG7NmHeNbu5SHq8MJ7aJa9PY/LktFbRstfMlqBr27MvQmfUxIIMD7YFYGNg+ZksPVMmdOwcoduPcgEuuo6/VyZ45g3jAYXl3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SGAP274CA0012.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::24) by
 SEZPR06MB6762.apcprd06.prod.outlook.com (2603:1096:101:17a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 03:18:04 +0000
Received: from SG1PEPF000082E2.apcprd02.prod.outlook.com
 (2603:1096:4:b6:cafe::2a) by SGAP274CA0012.outlook.office365.com
 (2603:1096:4:b6::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 03:18:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E2.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:18:04 +0000
Received: from ubuntu (unknown [172.20.64.99])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 8898940920E2;
	Mon, 30 Nov 2026 11:18:02 +0800 (CST)
Date: Mon, 30 Nov 2026 11:18:01 +0800
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com
Cc: devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 00/10] dmaengine: arm-dma350: Add slave support and
 Sky1 integration
Message-ID: <awzq6WmY2Kx4ppHD@ubuntu>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E2:EE_|SEZPR06MB6762:EE_
X-MS-Office365-Filtering-Correlation-Id: cd6ddbba-619d-471c-2041-08df4e908c23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|23010399003|1800799024|82310400026|10067099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	kILCqGn6zpLYN1uOS9QPr1I+kLdl+iegZlOH2PpDCcVJMO0E9AsBBAa5cDfBug5w2iEN67MIIlDlRJSshyOSH6figXlvUw6/vxqazmTR44WQpxMuVH9NpLlvGOpl3DJyjbPILmO4YThBYZS2KgBek6ujypw22IKgKNz39tX2NnK6bwEo1eitnyZCBgol3hBms/yWskbOiK4jH9r7uEOHDlqOojHgX6VTjNz6gCrWcpFnpfd9GRRRNukzmSFi8ATbey8+Y9QFAXh4RSa1brx2K0Auys62bP+nAdfDDz05SZzFUmjOZn1sdLFpelLI28BeQp2iNhN/+i8Tvqw80G6J0hpBpw0iKiDG/61k8xvwXbGpREICB5WrRr+F86WKfLlEOKWivOI2okC88MNnrK0R3gelnBKBCXzYYGuL7pWRM+D4qQ6WK5LUf4TqOwIJqLzsMm2GDz7uR1rb0CKXIU6QVCu5j1SjwqNeFmUw7jSXvJ1sKrbDaIfCD6bMF57haVkYZm4GbLrh4hVJgEO8HJiu/0FKi3Ev9kiYWho3KycUYhpCMAJ9xE3wpeFYWKkLyJQeWvupFTfE5xIqfOb0MZFlMFDrtfkc2tbzEqZk69CTNxMDwPVQdD2o9kS5nMsa6Vfrfd0MOR01SFaQp7H+4PRL6mZ4344pSDsKgIZjcWRs0iuzDY/dyEX4XIbgPVjzkdSzgVcs2e2B6KEKeSEzl4piQQ==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VMi6cN09qOUrDli2Ibwk9my07n8jo/AjQZoyHooTeQlfZTMUXPpblJ0gSJ3JO04xOMlIst5J2JufU/64IukvCOJHtahOKsel9X0oENGk3qXDetr7E00XSPhc+vm4acAuHVX3VOsdxNlQAN0HIgmzMJ+KDeo79fYDg+uzrlnxAmeZZs0jgn9wlX3G0YrKsNRnjt1F3gs6moGXSnPMjW1CCS2Ay738AzRfHnM55AK9nEch6fEwOeTs9MgV+1ef+U/Jqy8lLwyHc+fmp3HlqlZzEzTBiKWBf+WLDhhPDrOn7I2F6VVAqS9gLpsacjDL48cQO4Tu1DcYJint967u8inE8uVCZOtySqkWs1E4fLR8nciDiMM7kSazBH4qUm1RfkscBqAyyyBcB1muha9/pHwakXAWJ2jN7HTyX0uxbUdyYYuRGhIMsUlMbVW6TmIsf+sa
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:18:04.1005
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd6ddbba-619d-471c-2041-08df4e908c23
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E2.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6762

Hi,

Gentle ping on this series.

Thanks,
Jelly
