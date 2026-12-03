"
An EnumerationLiteral is a user-defined data value for an Enumeration.
"
Class {
	#name : 'OPUMLEnumerationLiteral',
	#superclass : 'OPUMLElement',
	#instVars : [
		'enumeration'
	],
	#category : 'OpenPonk-UML-Metamodel-SimpleClassifiers',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'SimpleClassifiers'
}

{ #category : 'accessing' }
OPUMLEnumerationLiteral >> classifier [
	"The classifier of this EnumerationLiteral derived to be equal to its Enumeration."

	^ self enumeration
]

{ #category : 'operations - stubs' }
OPUMLEnumerationLiteral >> classifierStub [
	"Derivation of Enumeration::/classifier"
	
	"{OCL} result = (enumeration)"
	
	self notYetImplemented

]

{ #category : 'accessing - InstanceSpecification' }
OPUMLEnumerationLiteral >> classifiers [
	^ (sharedGeneralizations at: #InstanceSpecification) classifiers
]

{ #category : 'accessing - InstanceSpecification' }
OPUMLEnumerationLiteral >> classifiers: aClassifier [
	(sharedGeneralizations at: #InstanceSpecification) classifiers: aClassifier
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - DeploymentTarget' }
OPUMLEnumerationLiteral >> deployedElements [
	^ (sharedGeneralizations at: #DeploymentTarget) deployedElements
]

{ #category : 'accessing - DeploymentTarget' }
OPUMLEnumerationLiteral >> deployments [
	^ (sharedGeneralizations at: #DeploymentTarget) deployments
]

{ #category : 'accessing - DeploymentTarget' }
OPUMLEnumerationLiteral >> deployments: aDeployment [
	(sharedGeneralizations at: #DeploymentTarget) deployments: aDeployment
]

{ #category : 'accessing' }
OPUMLEnumerationLiteral >> enumeration [
	"The Enumeration that this EnumerationLiteral is a member of."
	^ enumeration
]

{ #category : 'accessing' }
OPUMLEnumerationLiteral >> enumeration: anEnumeration [
	"The Enumeration that this EnumerationLiteral is a member of."
	| anOldEnumeration |
	anOldEnumeration := enumeration.
	enumeration := anEnumeration.
	(OPUMLToOneLink on: self identity slot: #enumeration:)
		oppositeToMany: #ownedLiterals;
		updateFrom: anOldEnumeration to: enumeration
]

{ #category : 'initialization' }
OPUMLEnumerationLiteral >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #InstanceSpecification.
	}
]

{ #category : 'initialization' }
OPUMLEnumerationLiteral >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DeploymentTarget put: (OPUMLDeploymentTarget newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DeployedArtifact put: (OPUMLDeployedArtifact newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #InstanceSpecification put: (OPUMLInstanceSpecification newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #EnumerationLiteral put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLEnumerationLiteral >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self deployments do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self slots do: [ :each | collectedElements addIfNotPresent: each ].
	self specification ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLEnumerationLiteral >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLEnumerationLiteral >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - NamedElement' }
OPUMLEnumerationLiteral >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - InstanceSpecification' }
OPUMLEnumerationLiteral >> slots [
	^ (sharedGeneralizations at: #InstanceSpecification) slots
]

{ #category : 'accessing - InstanceSpecification' }
OPUMLEnumerationLiteral >> slots: aSlot [
	(sharedGeneralizations at: #InstanceSpecification) slots: aSlot
]

{ #category : 'accessing - InstanceSpecification' }
OPUMLEnumerationLiteral >> specification [
	^ (sharedGeneralizations at: #InstanceSpecification) specification
]

{ #category : 'accessing - InstanceSpecification' }
OPUMLEnumerationLiteral >> specification: aValueSpecification [
	(sharedGeneralizations at: #InstanceSpecification) specification: aValueSpecification
]

{ #category : 'subsetting' }
OPUMLEnumerationLiteral >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - ParameterableElement' }
OPUMLEnumerationLiteral >> templateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) templateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLEnumerationLiteral >> templateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) templateParameter: aTemplateParameter
]

{ #category : 'accessing - PackageableElement' }
OPUMLEnumerationLiteral >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLEnumerationLiteral >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
