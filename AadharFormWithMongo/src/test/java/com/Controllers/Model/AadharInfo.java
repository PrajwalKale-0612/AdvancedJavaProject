package com.Controllers.Model;

import java.util.List;

import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

@Document(collection = "AadhaarFormData")
public class AadharInfo 
{
	@Id
	private String id;
	
	public String getId() 
	{
		return id;
	}
	public void setId(String id) 
	{
		this.id = id;
	}

	private String appType;
	private String preId;
	private String aNumber;
	private List<String> uType;
	private String fName;
	private String gender;
	private String dob;
	
	
	public void setuType(List<String> uType) 
	{
		this.uType = uType;
	}

	private String dobStatus;
	private String aCareOf;
	private String aHouseNo;
	private String aStreet;
	private String aLmark;
	private String aArea;
	private String aCity;
	private String aPostOff;
	private String aDist;
	private String aSDist;
	private String aState;
	private String aMob;
	private String aEmail;
	private String aPin;
	private String fDRel;
	private String fDName;
	private String verType;
	private String dPoi;
	private String dPoa;
	private String dDob;
	private String dPor;
	private Boolean declaration;
	
	public String getAppType() {
		return appType;
	}
	public void setAppType(String appType) {
		this.appType = appType;
	}
	public String getPreId() {
		return preId;
	}
	public void setPreId(String preId) {
		this.preId = preId;
	}
	public String getaNumber() {
		return aNumber;
	}
	public void setaNumber(String aNumber) {
		this.aNumber = aNumber;
	}
	
	public List<String> getuType() 
	{
		return uType;
	}

	public String getfName() {
		return fName;
	}
	public void setfName(String fName) {
		this.fName = fName;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getDob() {
		return dob;
	}
	public void setDob(String dob) {
		this.dob = dob;
	}
	public String getDobStatus() {
		return dobStatus;
	}
	public void setDobStatus(String dobStatus) {
		this.dobStatus = dobStatus;
	}
	public String getaCareOf() {
		return aCareOf;
	}
	public void setaCareOf(String aCareOf) {
		this.aCareOf = aCareOf;
	}
	public String getaHouseNo() {
		return aHouseNo;
	}
	public void setaHouseNo(String aHouseNo) {
		this.aHouseNo = aHouseNo;
	}
	public String getaStreet() {
		return aStreet;
	}
	public void setaStreet(String aStreet) {
		this.aStreet = aStreet;
	}
	public String getaLmark() {
		return aLmark;
	}
	public void setaLmark(String aLmark) {
		this.aLmark = aLmark;
	}
	public String getaArea() {
		return aArea;
	}
	public void setaArea(String aArea) {
		this.aArea = aArea;
	}
	public String getaCity() {
		return aCity;
	}
	public void setaCity(String aCity) {
		this.aCity = aCity;
	}
	public String getaPostOff() {
		return aPostOff;
	}
	public void setaPostOff(String aPostOff) {
		this.aPostOff = aPostOff;
	}
	public String getaDist() {
		return aDist;
	}
	public void setaDist(String aDist) {
		this.aDist = aDist;
	}
	public String getaSDist() {
		return aSDist;
	}
	public void setaSDist(String aSDist) {
		this.aSDist = aSDist;
	}
	public String getaState() {
		return aState;
	}
	public void setaState(String aState) {
		this.aState = aState;
	}
	public String getaMob() {
		return aMob;
	}
	public void setaMob(String aMob) {
		this.aMob = aMob;
	}
	public String getaEmail() {
		return aEmail;
	}
	public void setaEmail(String aEmail) {
		this.aEmail = aEmail;
	}
	public String getaPin() {
		return aPin;
	}
	public void setaPin(String aPin) {
		this.aPin = aPin;
	}
	public String getfDRel() {
		return fDRel;
	}
	public void setfDRel(String fDRel) {
		this.fDRel = fDRel;
	}
	public String getfDName() {
		return fDName;
	}
	public void setfDName(String fDName) {
		this.fDName = fDName;
	}
	public String getVerType() {
		return verType;
	}
	public void setVerType(String verType) {
		this.verType = verType;
	}
	public String getdPoi() {
		return dPoi;
	}
	public void setdPoi(String dPoi) {
		this.dPoi = dPoi;
	}
	public String getdPoa() {
		return dPoa;
	}
	public void setdPoa(String dPoa) {
		this.dPoa = dPoa;
	}
	public String getdDob() {
		return dDob;
	}
	public void setdDob(String dDob) {
		this.dDob = dDob;
	}
	public String getdPor() {
		return dPor;
	}
	public void setdPor(String dPor) {
		this.dPor = dPor;
	}
	
	

	public Boolean getDeclaration() {
	    return declaration;
	}

	public void setDeclaration(Boolean declaration) {
	    this.declaration = declaration;
	}
	
	@Override
	public String toString() 
	{
		return "AadharInfo [appType=" + appType + ", preId=" + preId + ", aNumber=" + aNumber + ", uType=" + uType
				+ ", fName=" + fName + ", gender=" + gender + ", dob=" + dob + ", dobStatus=" + dobStatus + ", aCareOf="
				+ aCareOf + ", aHouseNo=" + aHouseNo + ", aStreet=" + aStreet + ", aLmark=" + aLmark + ", aArea="
				+ aArea + ", aCity=" + aCity + ", aPostOff=" + aPostOff + ", aDist=" + aDist + ", aSDist=" + aSDist
				+ ", aState=" + aState + ", aMob=" + aMob + ", aEmail=" + aEmail + ", aPin=" + aPin + ", fDRel=" + fDRel
				+ ", fDName=" + fDName + ", verType=" + verType + ", dPoi=" + dPoi + ", dPoa=" + dPoa + ", dDob=" + dDob
				+ ", dPor=" + dPor + ", declaration=" + declaration + "]";
	}
	
	
}
