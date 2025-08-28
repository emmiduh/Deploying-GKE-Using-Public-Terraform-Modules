# Deploying GKE Using Public Terraform Modules

This project demonstrates how to deploy **Google Kubernetes Engine (GKE)** clusters on **Google Cloud** using **public Terraform modules** from the Terraform Registry.  

We focus on building reusable infrastructure, provisioning multiple environments, and applying cost-saving strategies for development while ensuring production reliability.

---

## 📖 Chapter Context
This repository corresponds to **Chapter 8** of *Terraform for Google Cloud Essential Guide*.  

- In [Chapter 4](#), we introduced **Terraform modules** and public registries.  
- In this chapter, we apply those concepts by leveraging two of the most popular Google Cloud modules from the [Terraform Registry](https://registry.terraform.io/):  
  - **Network Module**  
  - **Kubernetes Engine Module**

The full source code for this exercise is available here:  
👉 [GitHub – Terraform for Google Cloud Essential Guide (chap08)](https://github.com/PacktPublishing/Terraform-for-Google-Cloud-Essential-Guide/tree/main/chap08)

---

## 🚀 What You Will Learn
By completing this exercise, you will be able to:

1. **Develop a variable strategy** for flexible infrastructure configuration.  
2. **Provision a VPC network** using a public Terraform module.  
3. **Deploy a GKE cluster** using a public Terraform module.  
4. **Use Terraform workspaces** to provision and manage **development** and **production** environments.

---

## 🛠️ Technical Requirements
Before starting, ensure you have:

- A **Google Cloud project** (two projects recommended: one for dev, one for prod).  
- **Terraform installed** and ready to use.  
- Basic knowledge of **Kubernetes** and **GKE**.  
- (Optional) Use **Google Cloud Shell**, which simplifies setup by avoiding manual service account/IAM configurations.

⚠️ **Important:**  
This exercise provisions **two GKE clusters** with multiple VMs. Running both clusters simultaneously may incur costs and exceed quota limits. Be sure to:  
- Monitor your usage.  
- Destroy resources after completion.  
- Verify via the Google Cloud Console that all VMs are removed.  

---

## 📂 Environments
We will deploy **two nearly identical GKE clusters**:

- **Development**  
  - Zonal cluster (cost-efficient).  
  - Small **spot instances** for nodes.  

- **Production**  
  - Regional, high-availability cluster.  
  - Medium-sized **regular instances** for nodes.  

By using **Terraform workspaces**, both environments are managed with minimal code duplication, ensuring **dev/prod parity** ([12-Factor Principle](https://12factor.net/dev-prod-parity)).

---

## 📦 Using Public Modules
Instead of writing everything from scratch, we leverage:  

- **Google Cloud Network Module** → to provision the VPC and subnets.  
- **Google Cloud Kubernetes Engine Module** → to create GKE clusters.  

> Note: For enabling APIs and provisioning service accounts, we reuse code from previous chapters rather than relying on public modules.

---

## 🧹 Cleanup
After completing the exercise, always run:  

```bash
terraform destroy

---

## 📚 References

- [Terraform Registry – Google Cloud Modules](https://registry.terraform.io/namespaces/terraform-google-modules)
- [The Twelve-Factor App: Dev/Prod Parity](https://12factor.net/dev-prod-parity)
- [Google Kubernetes Engine (GKE) Documentation](https://cloud.google.com/kubernetes-engine/docs)

